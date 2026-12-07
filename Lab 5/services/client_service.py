from dao.client_dao import (
    call_sp_add_client,
    call_sp_add_reservation_by_values,
    create_client,
    delete_client,
    get_all_clients,
    get_client_by_id,
    get_client_reservations,
    get_clients_with_cars,
    update_client,
    call_sp_insert_noname_clients,
    call_sp_get_space_stats,
    call_sp_split_spaces_by_cursor
)


def fetch_all_clients(connection):
    return get_all_clients(connection)


def fetch_client_by_id(connection, client_id):
    return get_client_by_id(connection, client_id)


def add_client(connection, data):
    if not data or "full_name" not in data or "phone" not in data:
        raise ValueError("Missing required fields: full_name or phone")
    return create_client(connection, data)


def modify_client(connection, client_id, data):
    client = get_client_by_id(connection, client_id)
    if not client:
        return None
    return update_client(connection, client_id, data)


def remove_client(connection, client_id):
    return delete_client(connection, client_id)


def fetch_clients_with_cars(connection):
    return get_clients_with_cars(connection)


def fetch_client_reservations(connection):
    return get_client_reservations(connection)



def run_sp_add_client(connection, data):
    if not data or "full_name" not in data or "phone" not in data:
        raise ValueError("Missing required fields: full_name or phone")
    return call_sp_add_client(connection, data["full_name"], data["phone"])



def run_sp_add_reservation(connection, data):
    if not data or "phone" not in data or "space_number" not in data:
        raise ValueError("Missing required fields: phone or space_number")
    return call_sp_add_reservation_by_values(connection, data["phone"], data["space_number"])

def run_sp_insert_noname_clients(connection):
    return call_sp_insert_noname_clients(connection)

def run_sp_get_space_stats(connection):
    return call_sp_get_space_stats(connection)

def run_sp_split_spaces_by_cursor(connection):
    return call_sp_split_spaces_by_cursor(connection)