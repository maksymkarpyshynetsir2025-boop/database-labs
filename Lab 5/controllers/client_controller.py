from flask import Blueprint, jsonify, request
from config import get_db_connection
from services.client_service import (
    add_client,
    fetch_all_clients,
    fetch_client_by_id,
    fetch_client_reservations,
    fetch_clients_with_cars,
    modify_client,
    remove_client,
    run_sp_add_client,
    run_sp_add_reservation,
    run_sp_insert_noname_clients,
    run_sp_get_space_stats,
    run_sp_split_spaces_by_cursor,
)

client_bp = Blueprint("client_bp", __name__)


@client_bp.route("/clients", methods=["GET"])
def get_clients():
    try:
        conn = get_db_connection()
        clients = fetch_all_clients(conn)
        conn.close()
        return jsonify(clients), 200
    except Exception as e:
        return jsonify({"error": str(e)}), 500


@client_bp.route("/clients/<int:client_id>", methods=["GET"])
def get_client(client_id):
    try:
        conn = get_db_connection()
        client = fetch_client_by_id(conn, client_id)
        conn.close()
        if not client:
            return jsonify({"error": "Client not found"}), 404
        return jsonify(client), 200
    except Exception as e:
        return jsonify({"error": str(e)}), 500


@client_bp.route("/clients", methods=["POST"])
def create_new_client():
    try:
        data = request.get_json()
        conn = get_db_connection()
        new_client = add_client(conn, data)
        conn.close()
        return jsonify(new_client), 201
    except Exception as e:
        return jsonify({"error": str(e)}), 400


@client_bp.route("/clients/<int:client_id>", methods=["PUT"])
def update_existing_client(client_id):
    try:
        data = request.get_json()
        conn = get_db_connection()
        updated_client = modify_client(conn, client_id, data)
        conn.close()
        if not updated_client:
            return jsonify({"error": "Client not found"}), 404
        return jsonify(updated_client), 200
    except Exception as e:
        return jsonify({"error": str(e)}), 400


@client_bp.route("/clients/<int:client_id>", methods=["DELETE"])
def delete_existing_client(client_id):
    try:
        conn = get_db_connection()
        deleted_client = remove_client(conn, client_id)
        conn.close()
        if not deleted_client:
            return jsonify({"error": "Client not found"}), 404
        return jsonify({"message": "Client deleted successfully"}), 200
    except Exception as e:
        return jsonify({"error": str(e)}), 500


@client_bp.route("/clients-with-cars", methods=["GET"])
def get_clients_cars():
    try:
        connection = get_db_connection()
        data = fetch_clients_with_cars(connection)
        connection.close()
        return jsonify(data), 200
    except Exception as e:
        return jsonify({"error": str(e)}), 500


@client_bp.route("/client-reservations", methods=["GET"])
def get_reservations():
    try:
        connection = get_db_connection()
        data = fetch_client_reservations(connection)
        connection.close()
        return jsonify(data), 200
    except Exception as e:
        return jsonify({"error": str(e)}), 500



@client_bp.route("/sp/clients", methods=["POST"])
def sp_create_client():
    try:
        data = request.get_json()
        conn = get_db_connection()
        res = run_sp_add_client(conn, data)
        conn.close()
        return jsonify(res), 201
    except Exception as e:
        return jsonify({"error": str(e)}), 400



@client_bp.route("/sp/reservations", methods=["POST"])
def sp_create_reservation():
    try:
        data = request.get_json()
        conn = get_db_connection()
        res = run_sp_add_reservation(conn, data)
        conn.close()
        return jsonify(res), 201
    except Exception as e:
        return jsonify({"error": str(e)}), 400

@client_bp.route("/sp/noname-clients", methods=["POST"])
def sp_noname_clients():
    try:
        conn = get_db_connection()
        res = run_sp_insert_noname_clients(conn)
        conn.close()
        return jsonify(res), 201
    except Exception as e:
        return jsonify({"error": str(e)}), 400

@client_bp.route("/sp/space-stats", methods=["GET"])
def sp_space_stats():
    try:
        conn = get_db_connection()
        res = run_sp_get_space_stats(conn)
        conn.close()
        return jsonify(res), 200
    except Exception as e:
        return jsonify({"error": str(e)}), 400

@client_bp.route("/sp/split-spaces", methods=["POST"])
def sp_split_spaces():
    try:
        conn = get_db_connection()
        res = run_sp_split_spaces_by_cursor(conn)
        conn.close()
        return jsonify(res), 201
    except Exception as e:
        return jsonify({"error": str(e)}), 400