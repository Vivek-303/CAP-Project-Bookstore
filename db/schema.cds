using {
    cuid,
    managed
} from '@sap/cds/common';

namespace appl.db;

entity Books : cuid, managed {
    title  : String(40);
    author : Association to Authors;
}

entity Authors : cuid, managed {
    name  : String(40);
    books : Association to many Books
                on books.author = $self;
}

entity Chapters: cuid, managed {
    pgnumber: Integer;
    key book: Association to Books;
}