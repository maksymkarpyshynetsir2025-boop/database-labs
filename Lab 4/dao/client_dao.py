def get_all_clients(connection):
  cursor = connection.cursor(dictionary=True)
  cursor.execute("SELECT * FROM clients")
  result = cursor.fetchall()
  cursor.close()
  return result


def get_client_by_id(connection, client_id):
  cursor = connection.cursor(dictionary=True)
  cursor.execute("SELECT * FROM clients WHERE client_id = %s", (client_id,))
  result = cursor.fetchone()
  cursor.close()
  return result


def create_client(connection, data):
  cursor = connection.cursor(dictionary=True)
  query = "INSERT INTO clients (full_name, phone) VALUES (%s, %s)"
  cursor.execute(query, (data["full_name"], data["phone"]))
  connection.commit()
  new_id = cursor.lastrowid
  cursor.close()
  return get_client_by_id(connection, new_id)


def update_client(connection, client_id, data):
  cursor = connection.cursor(dictionary=True)
  query = "UPDATE clients SET full_name = %s, phone = %s WHERE client_id = %s"
  cursor.execute(query, (data["full_name"], data["phone"], client_id))
  connection.commit()
  cursor.close()
  return get_client_by_id(connection, client_id)


def delete_client(connection, client_id):
  client = get_client_by_id(connection, client_id)
  if not client:
    return None
  cursor = connection.cursor()
  cursor.execute("DELETE FROM clients WHERE client_id = %s", (client_id,))
  connection.commit()
  cursor.close()
  return client



def get_clients_with_cars(connection):
  cursor = connection.cursor(dictionary=True)
  query = """
        SELECT c.client_id, c.full_name AS client_name, c.phone, car.license_plate 
        FROM clients c
        JOIN cars car ON c.client_id = car.client_id
    """
  cursor.execute(query)
  result = cursor.fetchall()
  cursor.close()
  return result


def get_client_reservations(connection):
  cursor = connection.cursor(dictionary=True)
  query = """
        SELECT r.reservation_id, c.client_id, c.full_name, s.space_id, s.space_number 
        FROM reservations r
        JOIN clients c ON r.client_id = c.client_id
        JOIN parking_spaces s ON r.space_id = s.space_id
    """
  cursor.execute(query)
  result = cursor.fetchall()
  cursor.close()
  return result
