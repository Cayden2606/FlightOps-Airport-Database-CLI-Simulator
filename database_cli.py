import time
import hashlib
import threading
from pathlib import Path
from datetime import datetime
from rich.console import Console
from rich.prompt import Prompt, IntPrompt
from rich.panel import Panel
from rich.text import Text
from rich.table import Table
from rich import box
from rich.columns import Columns

import mysql.connector

console = Console()

def startup():
    global Connection, Cursor
    try:
        Connection = mysql.connector.connect(
            host="localhost",
            user="root",
            password="!password"
        )
        Cursor = Connection.cursor(buffered=True)
        Cursor.execute("USE sg_airport_database")
    except mysql.connector.Error as err:
        print(f"Startup Error: {err}")
        Connection = None
        Cursor = None

def shutdown():
    global Connection, Cursor
    if Cursor:
        Cursor.close()
    if Connection:
        Connection.close()

def clear_screen():
    print("\033c", end="")

# Animation Intro
def intro_sequence():
    FPS = 10  # frames per second
    HERE = Path(__file__).parent
    frame_file = HERE / "frames.txt"
    if not frame_file.exists():
        return  # skip animation if file missing

    with frame_file.open("r", encoding="utf-8") as f:
        frames = f.read().strip().split("\n\n")

    stop_flag = {"stop": False}

    def wait_for_enter():
        input("Press <Enter> to skip animation…\n")
        stop_flag["stop"] = True

    threading.Thread(target=wait_for_enter, daemon=True).start()

    clear_screen()
    print(frames[0])
    time.sleep(1 / FPS)

    try:
        while not stop_flag["stop"]:
            for frame in frames[1:]:
                if stop_flag["stop"]:
                    break
                clear_screen()
                print(frame)
                time.sleep(1 / FPS)
    except KeyboardInterrupt:
        pass

    clear_screen()

def get_choice(prompt, valid):
    while True:
        try:
            val = IntPrompt.ask(prompt)
            if val in valid:
                return val
            console.print("[red]Invalid option. Try again.[/red]")
        except ValueError:
            console.print("[red]Enter a number.[/red]")

def delete_records(table_name):
    while True:
        clear_screen()
        console.print(Panel.fit(f"DELETE record from {table_name.upper()}", style="bold red"))
        SQLQuery = f"SELECT * FROM {table_name} LIMIT 5"
        table_generation(SQLQuery, True, table_name)

        console.print("[bold yellow]Input [red]![/red] to cancel at any time.[/bold yellow]")

        Cursor.execute(f"DESCRIBE {table_name.upper()}")
        columns = Cursor.fetchall()

        values_PK = {}
        pk_datatypes = {}

        for column in columns:
            field, type_, null, key, default, extra = column
            if key == "PRI":
                Cursor.execute(f"SELECT DISTINCT `{field}` FROM {table_name}")
                rows = Cursor.fetchall()
                values_PK[field] = []
                for row in rows:
                    values_PK[field].append(row[0])

                try:
                    datatype = type_.split('(')[0]
                    datatype_limit = int(type_.split('(')[1][:-1])
                except:
                    datatype = type_
                    datatype_limit = None

                pk_datatypes[field] = (datatype, datatype_limit)

        pk_keys_list = list(values_PK.keys())
        pk_input_list = []

        for count in range(len(values_PK)):
            current_field = pk_keys_list[count]
            temp_keys_list = values_PK[current_field]
            datatype, datatype_limit = pk_datatypes[current_field]

            Cursor.execute(f"SELECT DISTINCT `{current_field}` FROM `{table_name}`")
            distinct_values = Cursor.fetchall()
            distinct_values_list = [str(row[0]) for row in distinct_values]

            console.print(f"\nExisting values for [bold cyan]{table_name}.{current_field}[/bold cyan]:", style="green bold")
            console.print(f"[{', '.join(distinct_values_list)}]")

            console.print(f"\nEnter the Primary key {count + 1} out of {len(values_PK)} [{current_field}]")
            while True:
                pk_input_choose = input(">>> ").strip()

                if pk_input_choose == "!":
                    console.print("[yellow bold]Delete canceled by user.[/yellow bold]")
                    return

                if datatype == "char":
                    if len(pk_input_choose) != datatype_limit:
                        console.print(f"Must be exactly {datatype_limit} characters.", style="red bold")
                        continue

                elif datatype == "varchar":
                    if len(pk_input_choose) > datatype_limit:
                        console.print(f"Must be at most {datatype_limit} characters.", style="red bold")
                        continue
                    elif len(pk_input_choose) == 0:
                        console.print("Please do not leave blank.", style="red bold")
                        continue

                elif datatype == "int":
                    try:
                        int(pk_input_choose)
                    except ValueError:
                        console.print("Must be a whole number.", style="red bold")
                        continue

                elif datatype == "datetime":
                    try:
                        datetime.strptime(pk_input_choose, "%Y-%m-%d %H:%M:%S")
                    except ValueError:
                        console.print("Format must be YYYY-MM-DD HH:MM:SS", style="red bold")
                        continue

                elif datatype == "date":
                    try:
                        datetime.strptime(pk_input_choose, "%Y-%m-%d")
                    except ValueError:
                        console.print("Format must be YYYY-MM-DD", style="red bold")
                        continue

                temp_keys_list_str = []
                for item in temp_keys_list:
                    temp_keys_list_str.append(str(item))

                is_valid = False
                for existing_value in temp_keys_list_str:
                    if pk_input_choose == existing_value:
                        is_valid = True
                        break

                if not is_valid:
                    console.print(f"The value {pk_input_choose} does not exist. Please re-enter.", style="red bold")
                    continue

                pk_input_list.append((current_field, pk_input_choose))
                break

        # Build WHERE clause from PK input
        SQL_where_pk_check = ""
        pk_values = []
        pk_col = []

        for index in range(len(pk_input_list)):
            key, value = pk_input_list[index]
            SQL_where_pk_check += f"`{key}` = %s"
            pk_values.append(value)
            pk_col.append(key)
            if index < len(pk_input_list) - 1:
                SQL_where_pk_check += " AND "

        # Fetch the matching record for confirmation
        SQLQuery_check = f"SELECT * FROM {table_name} WHERE {SQL_where_pk_check};"
        Cursor.execute(SQLQuery_check, pk_values)
        result = Cursor.fetchone()

        if result is None:
            console.print("[bold yellow]⚠ No record found with the provided primary key(s). Delete canceled.[/bold yellow]")
            return

        columns = []
        for desc in Cursor.description:
            columns.append(desc[0])

        table = Table(title="Record to be Deleted", box=box.ROUNDED, show_header=True, header_style="bold red")
        for col in columns:
            table.add_column(col, style="bold green")

        row_values = []
        for value in result:
            row_values.append(str(value))

        table.add_row(*row_values)
        console.print(table)

        text = Text()
        text.append("\nAre you sure you want to delete this record? ", style="bold red")
        text.append("[y/N]", style="bold yellow")
        console.print(text)

        while True:
            choice = input(">>> ").strip().lower()
            if choice == "y":
                break
            elif choice == "n":
                console.print("[yellow bold]Delete canceled by user.[/yellow bold]")
                return
            else:
                print("Please enter [y] to confirm or [n] to cancel.")


        # Execute DELETE statement
        SQLQuery_delete = f"DELETE FROM `{table_name}` WHERE {SQL_where_pk_check};"
        try:
            Cursor.execute(SQLQuery_delete, pk_values)
            Connection.commit()
            console.print("[green bold]✓ Record deleted successfully![/green bold]")

            pk_info = []

            for i in range(len(pk_col)):
                pk_info.append(f"{pk_col[i]}={pk_values[i]}")


            if len(pk_info) > 1:
                details = f"Deleted record {'; '.join(pk_info)}"
            else:
                details = f"Deleted record {pk_info[0]}"
           
            return str(details)

        except mysql.connector.Error as err:
            console.print(f"[red bold]✖ Delete failed (delete function): {err}[/red bold]")
        return pk_values


def update_records(table_name):
    while True:
        restart = False

        clear_screen()
        console.print(Panel.fit(f"UPDATE existing record in {table_name.upper()}", style="bold green"))
        SQLQuery = f"SELECT * FROM {table_name} LIMIT 5"
        table_generation(SQLQuery, True, table_name)

        console.print("[bold yellow]Input [red]![/red] to cancel at any time.[/bold yellow]")

        Cursor.execute(f"DESCRIBE {table_name.upper()}")
        columns = Cursor.fetchall()

        values_PK = {}
        pk_datatypes = {}

        for column in columns:
            field, type_, null, key, default, extra = column
            if key == "PRI":
                Cursor.execute(f"SELECT DISTINCT `{field}` FROM {table_name};")
                rows = Cursor.fetchall()
                values_PK[field] = []
                for row in rows:
                    values_PK[field].append(row[0])

                try:
                    datatype = type_.split('(')[0]
                    datatype_limit = int(type_.split('(')[1][:-1])
                except:
                    datatype = type_
                    datatype_limit = None

                pk_datatypes[field] = (datatype, datatype_limit)
            else:

                pass

        pk_keys_list = list(values_PK.keys())
        pk_input_list = []

        for count in range(len(values_PK)):
            current_field = pk_keys_list[count]
            temp_keys_list = values_PK[current_field]
            datatype, datatype_limit = pk_datatypes[current_field]

            Cursor.execute(f"SELECT DISTINCT `{current_field}` FROM `{table_name}`")
            distinct_values = Cursor.fetchall()
            distinct_values_list = [str(row[0]) for row in distinct_values]

            console.print(f"\nExisting values for [bold cyan]{table_name}.{current_field}[/bold cyan]:", style="green bold")
            console.print(f"[{', '.join(distinct_values_list)}]")

            console.print(f"\nEnter the Primary key {count+1} out of {len(values_PK)} [{current_field}]")
            while True:
                pk_input_choose = input(">>> ").strip()

                if pk_input_choose == "!":
                    console.print("[yellow bold]Update canceled by user.[/yellow bold]")
                    return

                if datatype == "char":
                    if len(pk_input_choose) != datatype_limit:
                        console.print(f"Must be exactly {datatype_limit} characters.", style="red bold")
                        continue

                elif datatype == "varchar":
                    if len(pk_input_choose) > datatype_limit:
                        console.print(f"Must be at most {datatype_limit} characters.", style="red bold")
                        continue
                    elif len(pk_input_choose) == 0:
                        console.print("Please do not leave blank.", style="red bold")
                        continue

                elif datatype == "int":
                    try:
                        int(pk_input_choose)
                    except ValueError:
                        console.print("Must be a whole number.", style="red bold")
                        continue

                elif datatype == "datetime":
                    try:
                        _ = datetime.strptime(pk_input_choose, "%Y-%m-%d %H:%M:%S")
                    except ValueError:
                        console.print("Format must be YYYY-MM-DD HH:MM:SS", style="red bold")
                        continue

                elif datatype == "date":
                    try:
                        _ = datetime.strptime(pk_input_choose, "%Y-%m-%d")
                    except ValueError:
                        console.print("Format must be YYYY-MM-DD", style="red bold")
                        continue

                temp_keys_list_str = []
                for item in temp_keys_list:
                    temp_keys_list_str.append(str(item))

                if pk_input_choose not in temp_keys_list_str:
                    console.print(f"The value {pk_input_choose} does not exist in the table. Please re-enter.", style="red bold")
                    continue

                pk_input_list.append((current_field, pk_input_choose))
                break

                
        # Build WHERE clause from PK input
        pk_values = []
        pk_col = []
        SQL_where_pk_check = ""
        for index in range(len(pk_input_list)):
            key, value = pk_input_list[index]
            SQL_where_pk_check += f"`{key}` = %s"
            pk_values.append(value)
            pk_col.append(key)
            if index < len(pk_input_list) - 1:
                SQL_where_pk_check += " AND "

        # Run SELECT query to check if record exists
        SQLQuery_check = f"SELECT * FROM {table_name} WHERE {SQL_where_pk_check};"
        Cursor.execute(SQLQuery_check, pk_values)
        result = Cursor.fetchone()

        if not result:
            console.print("[bold yellow]⚠ No record found with the provided primary key(s). Update canceled.[/bold yellow]")
            return  # Exit update_records early

        # Show the matched row in a table
        columns = []
        for desc in Cursor.description:
            columns.append(desc[0])
        display_columns = [] # Filter out the CreatAt and UpadtedAt (metadata too cluttered if shown, logs stored in auditlog so its fine)
        for col in columns:
            if col != "CreatedAt" and col != "UpdatedAt":
                display_columns.append(col)

        print()
        table = Table(title="Matching Record", box=box.ROUNDED, show_header=True, header_style="bold cyan")
        for col in display_columns:
            table.add_column(col, style="bold green")

        row_str_list = []
        for index in range(len(columns)):
            col_name = columns[index]
            cell_value = str(result[index])
            if col_name == "CreatedAt" or col_name == "UpdatedAt":
                continue  # Skip these columns as per requirement
            row_str_list.append(cell_value)

        table.add_row(*row_str_list)
        console.print(table)

        restart, insert_values = change_records(table_name, restart, "UPDATE", pk_input_list)
        if restart:
            return

        if table_name == 'AdminUsers':
            insert_values['Password'] = hashlib.sha256(insert_values['Password'].encode()).hexdigest()

        # SQL Update exisitng record command creation
        SQL_set_update_string = ""
        values_set_update_list = []

        for key in insert_values:
            SQL_set_update_string += f"`{key}` = %s, "
            values_set_update_list.append(insert_values[key])
        
        SQL_set_update_string = SQL_set_update_string[:-2]

        values_where_update_list = []
        SQL_where_update_string = ''
        for where_value in pk_input_list:
            SQL_where_update_string += f"`{where_value[0]}` = %s AND "
            values_where_update_list.append(where_value[1])

        SQL_where_update_string = SQL_where_update_string[:-5]

        SQLQuery_update = f"UPDATE `{table_name}` SET {SQL_set_update_string} WHERE {SQL_where_update_string};"

        try:
            Cursor.execute(SQLQuery_update, values_set_update_list + values_where_update_list)
            Connection.commit()
            console.print("\n[green bold]✓ Record inserted successfully![/green bold]")

            # Determine PK for audit log
            Cursor.execute(f"DESCRIBE `{table_name}`")
            columns = Cursor.fetchall()

            pk_info = []

            for i in range(len(pk_col)):
                pk_info.append(f"{pk_col[i]}={pk_values[i]}")

            if len(pk_info) > 1:
                details = f"Modified record {'; '.join(pk_info)}"
            else:
                details = f"Modified record {pk_info[0]}"

            return str(details)

        except mysql.connector.Error as err:
            console.print(f"[red bold]✖ Insert failed (update function): {err}[/red bold]")
        return
        
def change_records(table_name, restart, task_name, primary_keys_before_update):
    Cursor.execute(f"DESCRIBE {table_name.upper()}")
    columns = Cursor.fetchall()

    escape_sequence = False

    insert_values = {}
    
    if task_name == "UPDATE" and primary_keys_before_update is not None:
        for key_name, key_value in primary_keys_before_update:
            if key_name not in insert_values:
                insert_values[key_name] = key_value

    pk_count = 0
    for column in columns:
        field, type_, null, key, default, extra = column

        if key == "PRI":
            pk_count += 1

    if task_name == "ADD" and pk_count>1:
        pk_fields = []
        pk_values = []
        pk_fks = []

        # Step 1: Loop over all PK columns
        for column in columns:
            field, type_, null, key, default, extra = column

            if key == "PRI":
                pk_fields.append(field)

                # Determine datatype and limit for later validation
                try:
                    datatype = type_.split("(")[0]
                    datatype_limit = int(type_.split("(")[1][:-1])
                except:
                    datatype = type_
                    datatype_limit = None

                # Fetch FK references if exists
                Cursor.execute("""
                    SELECT REFERENCED_TABLE_NAME, REFERENCED_COLUMN_NAME
                    FROM information_schema.KEY_COLUMN_USAGE
                    WHERE TABLE_SCHEMA = DATABASE()
                    AND TABLE_NAME = %s
                    AND COLUMN_NAME = %s
                    AND REFERENCED_TABLE_NAME IS NOT NULL
                """, (table_name, field))
                fk_result = Cursor.fetchone()

                fk_allowed_values = None

                if fk_result is not None:
                    referenced_table, referenced_column = fk_result
                    Cursor.execute(f"SELECT DISTINCT `{referenced_column}` FROM `{referenced_table}`")
                    fk_rows = Cursor.fetchall()

                    fk_allowed_values = []
                    for row in fk_rows:
                        fk_allowed_values.append(str(row[0]).upper())

                    console.print(f"\nAllowed values for [bold cyan]{referenced_table}.{referenced_column}[/bold cyan]:", style="green bold")
                    console.print(fk_allowed_values)

                # Step 2: Loop until valid input is given
                while True:
                    console.print(f"\nPlease enter value for primary key column [bold cyan]{field}[/bold cyan]:")
                    pk_input = input(">>> ").strip()

                    if pk_input == "!":
                        console.print("[yellow bold]Entry canceled by user.[/yellow bold]")
                        restart = True
                        return restart, insert_values

                    # Validate FK if present
                    if fk_allowed_values is not None and pk_input.upper() not in fk_allowed_values:
                        console.print(f"[red bold]Invalid: Value must match one of the allowed FK values listed above.[/red bold]")
                        continue

                    # Validate datatype constraints
                    if datatype == "char" and datatype_limit is not None:
                        if len(pk_input) != datatype_limit:
                            console.print(f"Must be exactly {datatype_limit} characters.", style="red bold")
                            continue
                    elif datatype == "varchar" and datatype_limit is not None:
                        if len(pk_input) > datatype_limit:
                            console.print(f"Must be at most {datatype_limit} characters.", style="red bold")
                            continue
                        elif len(pk_input) == 0:
                            console.print("Cannot be blank.", style="red bold")
                            continue
                    elif datatype == "int":
                        try:
                            int(pk_input)
                        except ValueError:
                            console.print("Must be a whole number.", style="red bold")
                            continue
                    elif datatype == "datetime":
                        try:
                            _ = datetime.strptime(pk_input, "%Y-%m-%d %H:%M:%S")
                        except ValueError:
                            console.print("Must be in YYYY-MM-DD HH:MM:SS format.", style="red bold")
                            continue
                    elif datatype == "date":
                        try:
                            _ = datetime.strptime(pk_input, "%Y-%m-%d")
                        except ValueError:
                            console.print("Must be in YYYY-MM-DD format.", style="red bold")
                            continue

                    pk_values.append(pk_input)
                    insert_values[field] = pk_input
                    break

        # Step 3: After both PKs are collected, check the combination in the table
        if len(pk_fields) > 1:
            SQL_condition_list = []
            for pk_field in pk_fields:
                SQL_condition_list.append(f"`{pk_field}` = %s")
            SQL_where_clause = " AND ".join(SQL_condition_list)
            SQL_check = f"SELECT 1 FROM `{table_name}` WHERE {SQL_where_clause};"

            Cursor.execute(SQL_check, pk_values)
            existing_row = Cursor.fetchone()

            if existing_row is not None:
                console.print("[red bold]This combination of primary key values already exists. Restarting input from the first PK.[/red bold]")
                restart = True
                return restart, insert_values


    for column in columns:
        field, type_, null, key, default, extra = column

        if field in insert_values:
            continue

        statement_datatype = "value"

        if escape_sequence:
            break
        
        #Convert type into actual code stuff
        try: # Filter to get VARCHAR, CHAR
            datatype = type_.split('(')[0]
            datatype_limit = int(type_.split('(')[1][:-1])

        except:
            datatype = type_

        datatype_enum = []
        try: # Filter to get ENUM
            datatype = type_.split('(')[0]
            datatype_enum = str(type_.split('(')[1][:-1])
            datatype_enum = datatype_enum.replace("'", "")
            datatype_enum = list(datatype_enum.split(','))
            
        except:
            datatype = type_
        
        if extra == "auto_increment":
            continue
        
        else:
            if field in ["CreatedAt", "UpdatedAt", "AdminCreatedAt", "AdminUpdatedAt", "LastLogin"]:
                continue

            # Check if Primary key
            isPriKey = ""
            if key == "PRI":
                isPriKey = "(Pri Key)"
                if task_name == "UPDATE":
                    continue
            elif key == "MUL":
                isPriKey = "(Foreign Key)"
                Cursor.execute("""
                        SELECT REFERENCED_TABLE_NAME, REFERENCED_COLUMN_NAME
                        FROM information_schema.KEY_COLUMN_USAGE
                        WHERE TABLE_SCHEMA = DATABASE()
                        AND TABLE_NAME = %s
                        AND COLUMN_NAME = %s
                        AND REFERENCED_TABLE_NAME IS NOT NULL
                    """, (table_name, field))

                result = Cursor.fetchone()
                if not result:
                    console.print(f"[red bold]No FK reference found for column [cyan]{field}[/cyan] in table [cyan]{table_name}[/cyan].[/red bold]")
                    continue

                referenced_table, referenced_column = result

                Cursor.execute(f"SELECT DISTINCT {referenced_column} FROM {referenced_table}")

                ReturnedRows = Cursor.fetchall()

                distinct_fk_values = []
                for row in ReturnedRows:
                    distinct_fk_values.append(str(row[0]).upper())
                
                print()

                console.print(f"Allowed values for [bold cyan]{referenced_table}.{referenced_column}[/bold cyan]:", style="green bold")
                console.print(distinct_fk_values)

                
            

            #TODO: Also show the defualt value if have ig
            if datatype == "char":
                statement_datatype = "character"
                max_number = f"(exactly {datatype_limit} characters) "
            elif datatype == "varchar":
                statement_datatype = "variable character"
                max_number = f"(max {datatype_limit} characters) "
            elif datatype == "int":
                statement_datatype = "number"
                max_number = ''
            elif datatype == "datetime":
                statement_datatype = "date and time"
                max_number = '<YYYY-MM-DD HH:MM:SS> ' # Maybe can say the format here
            elif datatype == "date":
                statement_datatype = "date"
                max_number = '<YYYY-MM-DD> ' # Maybe can say the format here
            elif datatype == "enum":
                statement_datatype = "value"
                max_number = f'(options: {datatype_enum}) '
                
            statement = f"\nPlease enter the {statement_datatype} for [bold cyan]{field}[/bold cyan] {max_number}- "

            if null == "YES":
                statement += "[red bold]Optional[/red bold]" #TODO make the optional actually optional dont need do things if u dont want to
            else:
                statement += "[red bold]Required[/red bold]"
            
            if default is not None:
                statement += f"[yellow bold] (Default: {default})[/yellow bold]"

            if isPriKey != "":
                statement += f" [green bold]{isPriKey}[/green bold]"

            statement+=": "

            while True:

                console.print(statement)

                value_to_be_inserted = input(">>> ").strip()

                if value_to_be_inserted == "!":
                    escape_sequence = True
                    break

                if (default is not None) and (value_to_be_inserted == ""):
                    value_to_be_inserted = [default]
                    break

                if null == "YES" and value_to_be_inserted == "":
                    value_to_be_inserted = None
                    break

                if key == "PRI": 
                    if task_name == "UPDATE":
                        break

                    # Loop through to see all the unique, for entity integrity
                    Cursor.execute(f"SELECT {field} FROM {table_name}")
                    ReturnedRows = Cursor.fetchall()

                    isUnique = True

                    for row in ReturnedRows:
                        if value_to_be_inserted.upper() == str(row[0]).upper():
                            console.print(f"This is a Primary key, it must be [bold cyan]unique[/bold cyan]. Please re-enter.", style="red bold")
                            isUnique = False

                    if not isUnique:
                        continue
                
                elif key == "MUL":
                    # field --> is the column name
                    # table_name -> is the current table's name

                    if value_to_be_inserted.upper() not in distinct_fk_values:
                        console.print(f"This is a Foreign key, it must reference a value from [bold cyan]{referenced_table}.{referenced_column}[/bold cyan]. Please re-enter.", style="red bold")
                        continue
                    
                if datatype == "char":
                    if len(value_to_be_inserted) != datatype_limit:
                        console.print(f"Must be exactly {datatype_limit} characters.", style="red bold")
                        continue
                    else:
                        break

                elif datatype == "varchar":
                    if len(value_to_be_inserted) > datatype_limit:
                        console.print(f"Must be at most {datatype_limit} characters.", style="red bold")
                        continue
                    elif len(value_to_be_inserted) == 0:
                        console.print(f"Please do not leave blank.", style="red bold")
                        continue
                    else:
                        break

                elif datatype == "int":
                    try:
                        int(value_to_be_inserted)
                    except ValueError:
                        console.print("Must be a whole number.", style="red bold")
                        continue
                    else:
                        break

                elif datatype == 'datetime':
                    try:
                        _ = datetime.strptime(value_to_be_inserted, "%Y-%m-%d %H:%M:%S")
                    except ValueError:
                        console.print("Format must be YYYY-MM-DD HH:MM:SS", style="red bold")
                        continue
                    else:
                        break
                
                elif datatype == 'date':
                    try:
                        _ = datetime.strptime(value_to_be_inserted, "%Y-%m-%d")
                    except ValueError:
                        console.print("Format must be YYYY-MM-DD", style="red bold")
                        continue
                    else:
                        break
                elif datatype == "enum":
                    if value_to_be_inserted in datatype_enum:
                        break
                    else:
                        console.print(f"Please only use values in {datatype_enum}", style="red bold")
                        continue
                
            # if not skip_default:
            insert_values[field] = value_to_be_inserted

    if escape_sequence:
        console.print("\n[yellow bold]Record entry canceled by user.[/yellow bold]")
        restart = True
        return restart, insert_values

    print() 
    
    if task_name == "ADD":
        insert_update_text = "insert"
    else:
        insert_update_text = "update"
        old_table_update = Table(title=f"Old Table Data:", box=box.ROUNDED, show_header=True, header_style="bold cyan")
        old_table_update.add_column("Field", style="bold green")
        old_table_update.add_column("Value", style="bold yellow")

        if primary_keys_before_update != None:
            SQL_statement_Where_temp = ""
            values_where_temp_list = []
            for i in range(len(primary_keys_before_update)):
                key, value = primary_keys_before_update[i]
                SQL_statement_Where_temp += f"{key} = %s"
                values_where_temp_list.append(value)
                
                # Add 'AND' only if it's not the last item
                if i < len(primary_keys_before_update) - 1:
                    SQL_statement_Where_temp += " AND "

            SQL_statement_temp = f"SELECT * FROM {table_name} WHERE {SQL_statement_Where_temp}"
            try:
                Cursor.execute(SQL_statement_temp, values_where_temp_list)
                result = Cursor.fetchone()
                if result is None:
                    console.print("[bold yellow]⚠ No data found for the given keys.[/bold yellow]")
                    restart = True
                    return restart, insert_values
                    # how to make the code stop as in the same way as when i enter !
                else:
                    columns = []
                    for desc in Cursor.description:
                        if desc[0] == "CreatedAt" or desc[0] == "UpdatedAt" or desc[0] == "AdminCreatedAt" or desc[0] == "AdminUpdatedAt" or desc[0] == "LastLogin" :
                            continue
                        else:
                            columns.append(desc[0])
                    
                    index = 0
                    while index < len(columns):
                        col_name = columns[index]
                        col_value = result[index]
                        old_table_update.add_row(str(col_name), str(col_value))
                        index += 1

                Connection.commit() 
            except mysql.connector.Error as err:
                console.print(f"[red bold]✖ failed: {err}[/red bold]")

    table = Table(title=f"About to {insert_update_text}:", box=box.ROUNDED, show_header=True, header_style="bold cyan")
    table.add_column("Field", style="bold green")
    table.add_column("Value", style="bold yellow")
    
    for field, value in list(insert_values.items()):
        # Handle NULL values explicitly for better readability
        if type(value) == list:
            value_str = value[0]
            del insert_values[field]
        else:
            if value is not None:
                value_str = str(value)
            else:
                value_str = "[dim]None[/dim]"
        # Add the field-value pair as a table row
        table.add_row(str(field), value_str)
    
    if task_name == "ADD":
        console.print(table)
    else:
        console.print(Columns([old_table_update, Text("\n" * round((len(insert_values)+4)/2) + " >>> ", style="bold magenta"), table]))

    text = Text()
    text.append("\nConfirm? ", style="bold magenta")
    text.append("[y/N]", style="bold yellow")

    console.print(text)

    while True:
        choice = input(">>> ").strip().lower()
        if choice == "y":
            break
        elif choice == "n":
            restart = True
            break
        else:
            print("Please enter [y] to confirm or [n] to cancel.")

    return restart, insert_values
    
def add_records(table_name):
    while True:
        restart = False

        clear_screen()
        console.print(Panel.fit(f"ADD new record in {table_name.upper()}", style="bold green"))

        SQLQuery = f"SELECT * FROM {table_name} LIMIT 5"
        table_generation(SQLQuery, True, table_name)

        console.print("[bold yellow]Input [red]![/red] to cancel at any time.[/bold yellow]")

        restart, insert_values = change_records(table_name, restart, "ADD", None)
        if restart:
            return

        if table_name == 'AdminUsers':
            insert_values['Password'] = hashlib.sha256(insert_values['Password'].encode()).hexdigest()

        # SQL Insert new record command creation
        SQL_columns_to_add = ""
        SQL_values_to_add = ""
        values_to_add_list = []

        for key in insert_values:
            SQL_columns_to_add += f"{key}, "
            SQL_values_to_add += f"%s, "
            values_to_add_list.append(insert_values[key])
        
        SQL_columns_to_add = SQL_columns_to_add[:-2]
        SQL_values_to_add = SQL_values_to_add[:-2]

        SQLQuery_insert = f"INSERT INTO {table_name} ({SQL_columns_to_add}) VALUES ({SQL_values_to_add});"

        try:
            Cursor.execute(SQLQuery_insert, values_to_add_list)
            Connection.commit()
            console.print("[green bold]✓ Record inserted/updated successfully![/green bold]")
            
            # # Determine PK for audit log
            Cursor.execute(f"DESCRIBE `{table_name}`")
            columns = Cursor.fetchall()

            pk_fields = []
            for column in columns:
                field, type_, null, key, default, extra = column
                if key == "PRI":
                    pk_fields.append(field)

            pk_info = []
            try:
                # First try with CreatedAt
                for pk_field in pk_fields:
                    SQL_get_pk_value = f"SELECT `{pk_field}` FROM `{table_name}` ORDER BY `CreatedAt` DESC LIMIT 1;"
                    Cursor.execute(SQL_get_pk_value)
                    latest_record_PK = Cursor.fetchone()
                    if latest_record_PK is not None:
                        pk_info.append(f"{pk_field}={latest_record_PK[0]}")
                    else:
                        pk_info.append(f"{pk_field}=NULL")
            except mysql.connector.Error as err:
                # If CreatedAt is missing, fallback to AdminCreatedAt
                for pk_field in pk_fields:
                    SQL_get_pk_value = f"SELECT `{pk_field}` FROM `{table_name}` ORDER BY `AdminCreatedAt` DESC LIMIT 1;"
                    Cursor.execute(SQL_get_pk_value)
                    latest_record_PK = Cursor.fetchone()
                    if latest_record_PK is not None:
                        pk_info.append(f"{pk_field}={latest_record_PK[0]}")
                    else:
                        pk_info.append(f"{pk_field}=NULL")

            if len(pk_info) > 1:
                details = f"Added record {'; '.join(pk_info)}"
            else:
                details = f"Added record {pk_info[0]}"
            return str(details)

            # I need to find PK, Details ==> "Added record <PK>=<VALUE>"
            
        except mysql.connector.Error as err:
            console.print(f"[red bold]✖ Insert failed (change record function): {err}[/red bold]")
        return 

def table_generation(SQLQuery, notAllRows, table_name):
    # To know which columns are PK, FK
    Cursor.execute(f"DESCRIBE `{table_name}`")
    columns = Cursor.fetchall()

    dict_column_key = {}

    for column in columns:
        field, type_, null, key, default, extra = column
        dict_column_key[field] = key

    Cursor.execute(SQLQuery)
    ReturnedRows = Cursor.fetchall()

     # Get column names from Cursor.description
    column_names = []
    for desc in Cursor.description:
        column_names.append(desc[0])

    display_columns = [] # Filter out the CreatAt and UpadtedAt (metadata too cluttered if shown, logs stored in auditlog so its fine)
    for col in column_names:
        if col != "CreatedAt" and col != "UpdatedAt":
            display_columns.append(col)

    # Create a Rich table
    table = Table(show_header=True, header_style="bold cyan", box=box.ROUNDED)

    # Add column headers
    for column in display_columns:
        key_type = dict_column_key.get(column, "")
        if key_type == "PRI":
            table.add_column(f"[bold green]{column}[/bold green]")
        elif key_type == "MUL":  # likely FK
            table.add_column(f"[bold magenta]{column}[/bold magenta]")
        else:
            table.add_column(f"[bold cyan]{column}[/bold cyan]")

    # Add each row of data
    for row in ReturnedRows:
        row_str_list = []
        for index in range(len(column_names)):
            col_name = column_names[index]
            cell_value = str(row[index])
            if col_name == "CreatedAt" or col_name == "UpdatedAt":
                continue 
            row_str_list.append(cell_value)

        table.add_row(*row_str_list)

    if notAllRows:
        dot_rows = []
        for i in range(len(display_columns)):
            dot_rows.append("⋮")

        table.add_row(*dot_rows)

    console.print(table)
    console.print("[bold green]■[/bold green] Primary Key   [bold magenta]■[/bold magenta] Foreign Key   [bold cyan]■[/bold cyan] Other Columns\n")

def reading_records(table_name):
    clear_screen()

    if table_name == "AdminUsers":
        column_timestamp_name = "AdminCreatedAt"
    elif table_name == "AuditLog":
        column_timestamp_name = "Timestamp"
    else:
        column_timestamp_name = "CreatedAt"

    console.print(Panel.fit(f"VIEW {table_name.upper()}", style="bold green"))
    console.print("[1] Show All Records")
    console.print("[2] Show Top 10 Records")
    console.print("[3] Custom Number of Records")
    console.print("[0] Exit")
    print()
    choice = get_choice("Select option", {0, 1, 2 ,3})

    if choice == 3:
        while True:
            try:
                num = IntPrompt.ask("Enter number of records to display")
                break
            except ValueError:
                console.print("[red]Enter a number.[/red]")
    if choice == 0:
        return
    
    print()
    console.print(Panel.fit(f"Sort By", style="cyan"))
    console.print("[1] Default")
    console.print("[2] Ascending (oldest first)")
    console.print("[3] Descending (latest first)")
    console.print("[0] Cancel")
    print()
    choice_sort = get_choice("Select option", {0, 1, 2, 3})

    if choice_sort == 1:
        SQL_orderby = ""
    elif choice_sort == 2:
        SQL_orderby = f"ORDER BY {column_timestamp_name} ASC"
    elif choice_sort == 3:
        SQL_orderby = f"ORDER BY {column_timestamp_name} DESC"

    notAllRows = False

    if choice == 0 or choice_sort == 0:         
        return
    elif choice == 1:
        SQLQuery = f"SELECT * FROM {table_name} {SQL_orderby}"
        notAllRows = False
    elif choice == 2:
        SQLQuery = f"SELECT * FROM {table_name}  {SQL_orderby} LIMIT 10"
        notAllRows = True
    elif choice == 3:
        
        Cursor.execute(f"SELECT * FROM {table_name}")
        rows = Cursor.fetchall()
        row_count = len(rows)

        if row_count >= num:
            notAllRows = True
        else:
            notAllRows = False

        SQLQuery = f"SELECT * FROM {table_name}  {SQL_orderby} LIMIT {num}"

    print()
    table_generation(SQLQuery, notAllRows, table_name)
    return f"Viewed records in {table_name}"

def role_selection():
    clear_screen()
    startup()
    console.print(Panel.fit(Text("✈ FlightOps Manager", justify="center", style="bold cyan"), title="Login", subtitle="Select your role"))
    console.print("[1] Admin")
    console.print("[2] Front Desk (view only)")
    console.print("[0] Exit")

    choice = get_choice("Select role", {0, 1, 2})
    if choice == 1:
        console.print("\n[bold yellow]Input [red]![/red] to cancel at any time.[/bold yellow]\n")

        while True:
            usr = Prompt.ask("Enter admin username")
            if usr == "!":
                return "exit", "exit"
            pwd_input = Prompt.ask("Enter admin password", password=True)
            if pwd_input == "!":
                return "exit", "exit"
            
            # Hash the entered password
            hashed_input = hashlib.sha256(pwd_input.encode()).hexdigest()

            # Correct query syntax with parameterized SQL
            SQL_user_pass = "SELECT `Password`, `Role` FROM AdminUsers WHERE Username = %s"

            try:
                Cursor.execute(SQL_user_pass, (usr,))
                result = Cursor.fetchone()

                if result is None:
                    console.print("[red]Username not found. Try again.[/red]")
                    continue

                stored_hash = result[0]
                stored_role = result[1]

                if hashed_input == stored_hash:
                    console.print("[green bold]✓ Login successful![/green bold]")
                    update_lastlogin_admins(usr)
                    break
                else:
                    console.print("[red]Wrong password. Try again.[/red]")
            except mysql.connector.Error as err:
                console.print(f"[red bold]✖ Database error: {err}[/red bold]")
        return stored_role, usr

    elif choice == 2:
        return "frontdesk", "frontdesk"

    return "exit", "exit"

def superadmin_menu(usr):
    while True:
        clear_screen()
        console.print(Panel.fit("SUPER ADMIN DASHBOARD", style="bold yellow"))
        console.print("[1] Airports")
        console.print("[2] Planes")
        console.print("[3] Flights")
        console.print("[4] Arrivals")
        console.print("[5] Departures")
        console.print("[6] Employees")
        console.print("[7] Passengers")
        console.print("[8] Bookings")
        console.print("[9] Flight Crew")
        console.print("[10] Admin Users")
        console.print("[11] Audit Log")
        console.print("[0] Logout")
        choice = get_choice("Choice", set(range(12)))
        if choice == 0:
            break

        # Database UI STUFF
        mapping = {
                1: "Airports",
                2: "Planes",
                3: "Flights",
                4: "Arrivals",
                5: "Departures",
                6: "Employees",
                7: "Passengers",
                8: "Bookings",
                9: "Flightcrew",
                10: "AdminUsers",
                11: "AuditLog",
            }
        if choice == 11:
            reading_records(mapping[choice])
            add_to_audit_log("VIEW", "AuditLog", None, usr)
        else:
            admin_crud_menu(mapping[choice], usr)   

def admin_menu(usr):
    while True:
        clear_screen()
        console.print(Panel.fit("ADMIN DASHBOARD", style="bold green"))
        console.print("[1] Airports")
        console.print("[2] Planes")
        console.print("[3] Flights")
        console.print("[4] Arrivals")
        console.print("[5] Departures")
        console.print("[6] Employees")
        console.print("[7] Passengers")
        console.print("[8] Bookings")
        console.print("[9] Flight Crew")
        console.print("[0] Logout")
        choice = get_choice("Choice", set(range(10)))
        if choice == 0:
            break

        # Database UI STUFF
        mapping = {
                1: "Airports",
                2: "Planes",
                3: "Flights",
                4: "Arrivals",
                5: "Departures",
                6: "Employees",
                7: "Passengers",
                8: "Bookings",
                9: "Flightcrew",
            }
        admin_crud_menu(mapping[choice], usr)

def crud_selector(action, entity): 
    if action == "ADD":
        details = add_records(entity)
    elif action == "VIEW":
        details = reading_records(entity)
    elif action == "UPDATE":
        details = update_records(entity)
    elif action == "DELETE":
        details = delete_records(entity)
    return details

def admin_crud_menu(entity, usr):
    while True:
        clear_screen()
        console.print(Panel.fit(f"Manage {entity}", style="bold blue"))
        console.print("[1] Add new record")
        console.print("[2] View all records")
        console.print("[3] Update a record")
        console.print("[4] Delete a record")
        console.print("[0] Back")
        choice = get_choice("Choice", {0, 1, 2, 3, 4})
        if choice == 0:
            break
        elif choice == 1:
            action = "ADD"
            details = crud_selector(action, entity)
        elif choice == 2:
            action = "VIEW"
            details = crud_selector(action, entity)
        elif choice == 3:
            action = "UPDATE"
            details = crud_selector(action, entity)
        elif choice == 4:
            action = "DELETE"
            details = crud_selector(action, entity)
        
        add_to_audit_log(action, entity, details, usr)

def add_to_audit_log(action, entity, details, usr):
    if details is None:
        input("Press Enter to continue… ")
    else:
        console.print(f"{action} on {entity} executed at {datetime.now()}\n", style="cyan")
        SQL_audit_log = f"INSERT INTO AuditLog (Username, TableName, ActionType, Details) VALUES (%s, %s, %s, %s);"

        action_map = {
            "ADD": "CREATE",
            "VIEW": "READ",
            "UPDATE": "UPDATE",
            "DELETE": "DELETE"
        }

        if entity == "AdminUser" or entity == "AuditLog":
            return
        else:
            try:
                Cursor.execute(SQL_audit_log, (usr, entity, action_map[action.upper()], details))
                Connection.commit()
            except mysql.connector.Error as err:
                console.print(f"[red bold]✖ Failed: {err}[/red bold]")
                pass

        input("Press Enter to continue… ")
        return

def frontdesk_menu(usr):
    while True:
        clear_screen()
        console.print(Panel.fit("FRONT DESK - View data", style="bold magenta"))
        console.print("[1] Flights")
        console.print("[2] Arrivals")
        console.print("[3] Departures")
        console.print("[4] Passengers")
        console.print("[5] Bookings")
        console.print("[6] Airports")
        console.print("[0] Logout")
        choice = get_choice("Choice", {0, 1, 2, 3, 4, 5, 6})
        if choice == 0:
            break
        elif choice == 1:
            entity = "Flights"
        elif choice == 2:
            entity = "Arrivals"
        elif choice == 3:
            entity = "Departures"
        elif choice == 4:
            entity = "Passengers"
        elif choice == 5:
            entity = "Bookings"
        elif choice == 6:
            entity = "Airports"

        _ = crud_selector("VIEW", entity)
        add_to_audit_log("VIEW", entity, f"Viewed records in {entity}", usr)

def update_lastlogin_admins(user):
    SQL_query_lastlogin = "UPDATE `AdminUsers` SET `LastLogin` = %s WHERE `Username` = %s;"
    now = datetime.now().strftime('%Y-%m-%d %H:%M:%S') 
    Cursor.execute(SQL_query_lastlogin, (now, user))
    Connection.commit()
    return

def main():
    intro_sequence()
    while True:
        role, usr = role_selection()
        if role == "admin":
            admin_menu(usr)
        elif role == "superadmin":
            superadmin_menu(usr)
        elif role == "frontdesk":
            frontdesk_menu(usr)
        else:
            console.print("[bold]Goodbye![/bold]")
            shutdown()
            intro_sequence()

if __name__ == "__main__":
    main()