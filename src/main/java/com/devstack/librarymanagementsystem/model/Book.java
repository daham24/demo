package com.devstack.librarymanagementsystem.model;

public class Book {
    private String bookID;
    private String title;
    private String author;
    private String genre;
    private String ISBN;
    private int quantity;
    private String type;

    public Book() {}

    public Book(String bookID, String title, String author, String genre, String ISBN, int quantity, String type) {
        this.bookID = bookID;
        this.title = title;
        this.author = author;
        this.genre = genre;
        this.ISBN = ISBN;
        this.quantity = quantity;
        this.type = type;
    }

    public String getBookID() {
        return bookID;
    }

    public void setBookID(String bookID) {
        this.bookID = bookID;
    }

    public String getTitle() {
        return title;
    }

    public void setTitle(String title) {
        this.title = title;
    }

    public String getAuthor() {
        return author;
    }

    public void setAuthor(String author) {
        this.author = author;
    }

    public String getGenre() {
        return genre;
    }

    public void setGenre(String genre) {
        this.genre = genre;
    }

    public String getISBN() {
        return ISBN;
    }

    public void setISBN(String ISBN) {
        this.ISBN = ISBN;
    }

    public int getQuantity() {
        return quantity;
    }

    public void setQuantity(int quantity) {
        this.quantity = quantity;
    }

    public String getType() {
        return type;
    }

    public void setType(String type) {
        this.type = type;
    }

    public String displayInfo(){
        return "Book: " + title + " by " + author;
    }

    public String getTypeLabel() {
        return "Book";
    }

    // Save to file — base fields (subclasses extend this)
    public String toFileString() {
        return bookID + "|" + title + "|" + author + "|" + genre + "|"
                + ISBN + "|" + quantity + "|" + type;
    }

    // Parse from file — factory method returns correct subclass
    public static Book fromFileString(String line) {
        String[] p = line.split("\\|");
        String type = p[6];

        if (type.equals("ebook")) {
            // bookId|title|author|genre|ISBN|quantity|type|fileFormat|downloadUrl
            EBook eb = new EBook();
            eb.setBookID(p[0]);
            eb.setTitle(p[1]);
            eb.setAuthor(p[2]);
            eb.setGenre(p[3]);
            eb.setISBN(p[4]);
            eb.setQuantity(Integer.parseInt(p[5]));
            eb.setType(p[6]);
            eb.setFileFormat(p.length > 7 ? p[7] : "");
            eb.setDownloadUrl(p.length > 8 ? p[8] : "");
            return eb;

        } else {
            // bookId|title|author|genre|ISBN|quantity|type|shelfLocation|pageCount
            PrintedBook pb = new PrintedBook();
            pb.setBookID(p[0]);
            pb.setTitle(p[1]);
            pb.setAuthor(p[2]);
            pb.setGenre(p[3]);
            pb.setISBN(p[4]);
            pb.setQuantity(Integer.parseInt(p[5]));
            pb.setType(p[6]);
            pb.setShelfLocation(p.length > 7 ? p[7] : "");
            pb.setPageCount(p.length > 8 ? Integer.parseInt(p[8]) : 0);
            return pb;
        }

//        @Override
//        public String toString() {
//            return "Book{id=" + bookID + ", title=" + title + ", type=" + type + "}";
//        }
    }

}
