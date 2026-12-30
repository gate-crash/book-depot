import uvicorn
from fastapi import FastAPI, Body, APIRouter, Query
from fastapi.middleware.cors import CORSMiddleware
from configparser import ConfigParser
import os
from typing import Annotated

import src.util.database.repo as repo
from src.util.database import database
from src.util.dataModels import DataModels

database = database.Database()
repo = repo.DatabaseRepo(database.conn)

config = ConfigParser()

config_path = os.path.join(os.path.dirname(os.path.abspath(__file__)), '../util/config.ini')
config.read(config_path)
server_config = config["server"]

host = server_config["address"]
port = int(server_config["port"])

app = FastAPI()

origins = [
    "http://localhost:8000",
]

app.add_middleware(
    CORSMiddleware,
    allow_origins=origins,
    allow_credentials=True,
    allow_methods=["*"],  # Explicitly sets the allowed methods
    allow_headers=["*"],  # Allows all headers; customize this list if needed
)


class Server:

    def __init__(self):
        self.router = APIRouter()

        self.router.add_api_route("/get-message", self.read_root, methods=["GET"])

        self.router.add_api_route("/bookcases", self.fetch_bookcases, methods=["GET"])
        self.router.add_api_route("/bookcase", self.get_bookcase_by_id, methods=["GET"])
        self.router.add_api_route("/bookcase/add", self.add_bookcase, methods=["POST"])
        self.router.add_api_route('/bookcase/delete', self.delete_bookcase, methods=["POST"])
        self.router.add_api_route("/bookcase/update", self.update_bookcase, methods=["POST"])

        self.router.add_api_route("/shelves", self.fetch_shelves, methods=["GET"])
        self.router.add_api_route("/shelf", self.get_shelf_by_id, methods=["GET"])
        self.router.add_api_route("/shelf/add", self.add_shelf, methods=["POST"])
        self.router.add_api_route("/shelf/get-books", self.get_books_by_shelf, methods=["GET"])
        self.router.add_api_route("/shelf/delete", self.delete_shelf, methods=["POST"])
        self.router.add_api_route("/shelf/update", self.update_shelf, methods=["POST"])

        self.router.add_api_route("/books", self.fetch_all_books, methods=["GET"])
        self.router.add_api_route("/book", self.get_book_by_id, methods=["GET"])
        self.router.add_api_route("/book/add", self.add_book, methods=["POST"])
        self.router.add_api_route("/book/delete", self.delete_book, methods=["POST"])
        self.router.add_api_route("/books/find_by_title", self.find_book_by_title, methods=["POST"])
        self.router.add_api_route("/books/search", self.broad_book_search, methods=["POST"])
        self.router.add_api_route("/book/update", self.update_book, methods=["POST"])

        self.router.add_api_route("/loan/add", self.create_possession, methods=["POST"])
        self.router.add_api_route("/loans", self.fetch_possessions, methods=["GET"])
        self.router.add_api_route("/loan", self.get_loan_by_id, methods=["GET"])
        self.router.add_api_route("/loan/delete", self.delete_possession, methods=["POST"])
        self.router.add_api_route("/loan/update", self.update_possession, methods=["POST"])

        self.router.add_api_route("/author/add", self.add_author, methods=["POST"])
        self.router.add_api_route("/authors", self.fetch_authors, methods=["GET"])
        self.router.add_api_route("/author", self.get_author_by_id, methods=["GET"])
        self.router.add_api_route("/author/delete", self.delete_author, methods=["POST"])
        self.router.add_api_route("/author/update", self.update_author, methods=["POST"])

        app.include_router(self.router)

    def run(self):
        uvicorn.run(app, host=host, port=port)

    async def read_root(self):
        return {"message": "Book Depot is up and running."}

    async def fetch_bookcases(self):
        bookcases = repo.fetch_all_bookcases()
        return {"bookcases": bookcases}

    async def fetch_shelves(self, bookcase: Annotated[list[str] | None, Query()] = None):

        bookcase = bookcase[0]

        shelves = repo.get_shelves(bookcase)
        return {"shelves": shelves}

    async def fetch_all_books(self):
        books = repo.fetch_all_books()
        return {"books": books}

    async def get_book_by_id(self, id: Annotated[list[str] | None, Query()] = None):
        book_id = id[0]

        book = repo.get_single_record_by_id(table='books', id=book_id)

        return book

    async def get_bookcase_by_id(self, id: Annotated[list[str] | None, Query()] = None):
        bookcase_id = id[0]

        bookcase = repo.get_single_record_by_id(table='bookcases', id=bookcase_id)

        return bookcase

    async def get_shelf_by_id(self, id: Annotated[list[str] | None, Query()] = None):
        shelf_id = id[0]

        shelf = repo.get_single_record_by_id(table='shelves', id=shelf_id)

        return shelf

    async def get_author_by_id(self, id: Annotated[list[str] | None, Query()] = None):
        author_id = id[0]

        author = repo.get_single_record_by_id(table='authors', id=author_id)

        return author

    async def get_loan_by_id(self, id: Annotated[list[str] | None, Query()] = None):
        loan_id = id[0]

        loan = repo.get_single_record_by_id(table='possessions', id=loan_id)

        return loan

    async def get_books_by_shelf(self, shelf: Annotated[list[str] | None, Query()] = None):
        shelf = shelf[0]

        books = repo.fetch_books_by_shelf(shelf)

        return {"books": books}

    async def add_book(self, data: dict = Body(...)):

        try:
            data = DataModels.Book(**data).clean_dict()

            try:
                repo.insert_data(table_name='books', data=data)
                return {"message": "Book added successfully", "data": data}
            except Exception as e:
                return {"message": "Something went wrong.", "error": str(e)}

        except Exception as e:
            return {"message": "Data error.", "error": str(e), "data": data}

    async def add_bookcase(self, data: dict = Body(...)):

        try:
            data = DataModels.Bookcase(**data).clean_dict()

            try:
                repo.insert_data(table_name='bookcases', data=data)
                return {"message": "Bookcase added successfully", "data": data}
            except Exception as e:
                return {"message": "Something went wrong.", "error": str(e)}

        except Exception as e:
            return {"message": "Data error.", "error": str(e), "data": data}

    async def add_shelf(self, data: dict = Body(...)):

        try:
            data = DataModels.Shelf(**data).clean_dict()

            try:
                repo.insert_data(table_name='shelves', data=data)
                return {"message": "Shelf added successfully", "data": data}
            except Exception as e:
                return {"message": "Something went wrong.", "error": str(e)}

        except Exception as e:
            return {"message": "Data error.", "error": str(e), "data": data}

    async def create_possession(self, data: dict = Body(...)):

        try:
            data = DataModels.Possession(**data).clean_dict()

            try:
                repo.insert_data(table_name='possessions', data=data)
                return {"message": "Possession added successfully", "data": data}
            except Exception as e:
                return {"message": "Something went wrong.", "error": str(e)}

        except Exception as e:
            return {"message": "Data error.", "error": str(e), "data": data}

    async def fetch_possessions(self, data: dict = Body(...)):
        loans = repo.fetch_all_possessions()
        return {"loans": loans}

    async def delete_bookcase(self, data: dict = Body(...)):
        bookcase = data["id"]

        data = repo.set_data_to_deleted(table='bookcases', id=bookcase)

        return {"bookcase": data}

    async def delete_shelf(self, data: dict = Body(...)):
        shelf = data["id"]

        data = repo.set_data_to_deleted(table='shelves', id=shelf)

        return {"shelf": data}

    async def delete_book(self, data: dict = Body(...)):
        book = data["id"]

        data = repo.set_data_to_deleted(table='books', id=book)

        return {"book": data}

    async def delete_possession(self, data: dict = Body(...)):
        possession = data["id"]

        data = repo.set_data_to_deleted(table='possessions', id=possession)

        return {"bookcase": data}

    async def fetch_authors(self):
        authors = repo.fetch_all_authors()
        return {"authors": authors}

    async def add_author(self, data: dict = Body(...)):
        try:
            data = DataModels.Author(**data).clean_dict()

            try:
                repo.insert_data(table_name='authors', data=data)
                return {"message": "Author added successfully", "data": data}
            except Exception as e:
                return {"message": "Something went wrong.", "error": str(e)}

        except Exception as e:
            return {"message": "Data error.", "error": str(e), "data": data}

    async def delete_author(self, data: dict = Body(...)):
        author = data["id"]

        data = repo.set_data_to_deleted(table='authors', id=author)

        return {"author": data}

    async def find_book_by_title(self, data: dict = Body(...)):
        try:
            data["search"] = str(data["search"])
        except Exception as e:
            return {"message": "Titles must be strings.", "error": str(e)}

        books = repo.find_book_by_title(data['search'])

        return {"books": books}

    async def broad_book_search(self, data: dict = Body(...)):
        try:
            data["search"] = str(data["search"])
        except Exception as e:
            return {"message": "Search must be string.", "error": str(e)}

        books = repo.broad_book_search(data['search'])

        return {"books": books}

    async def update_book(self, data: dict = Body(...)):
        try:
            data["id"] = str(data["id"])
        except Exception as e:
            return {"message": "Data error.", "error": str(e)}

        book_data = DataModels.Book(**data).clean_dict()
        repo.update_record(
            'books',
            data["id"],
            book_data
        )

        return {"book": book_data}

    async def update_shelf(self, data: dict = Body(...)):
        try:
            data["id"] = str(data["id"])
        except Exception as e:
            return {"message": "Data error.", "error": str(e)}

        book_data = DataModels.Shelf(**data).clean_dict()
        repo.update_record(
            'shelves',
            data["id"],
            book_data
        )

        return {"shelf": book_data}

    async def update_bookcase(self, data: dict = Body(...)):
        try:
            data["id"] = str(data["id"])
        except Exception as e:
            return {"message": "Data error.", "error": str(e)}

        book_data = DataModels.Bookcase(**data).clean_dict()
        repo.update_record(
            'bookcases',
            data["id"],
            book_data
        )

        return {"bookcase": book_data}

    async def update_possession(self, data: dict = Body(...)):
        try:
            data["id"] = str(data["id"])
        except Exception as e:
            return {"message": "Data error.", "error": str(e)}

        book_data = DataModels.Possession(**data).clean_dict()
        repo.update_record(
            'possessions',
            data["id"],
            book_data
        )

        return {"loan": book_data}

    async def update_author(self, data: dict = Body(...)):
        try:
            data["id"] = str(data["id"])
        except Exception as e:
            return {"message": "Data error.", "error": str(e)}

        book_data = DataModels.Author(**data).clean_dict()
        repo.update_record(
            'authors',
            data["id"],
            book_data
        )

        return {"author": book_data}