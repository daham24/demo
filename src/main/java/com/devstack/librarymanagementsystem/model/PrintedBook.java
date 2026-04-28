package com.devstack.librarymanagementsystem.model;

public class PrintedBook extends Book{
    private String shelfLocation;  // e.g. "A3-Shelf2"
    private int pageCount;

    public PrintedBook() {
        super();
        setType("printed");
    }

    public PrintedBook(String bookId, String title, String author, String genre,
                       String isbn, int quantity, String shelfLocation, int pageCount) {
        super(bookId, title, author, genre, isbn, quantity, "printed");
        this.shelfLocation = shelfLocation;
        this.pageCount = pageCount;
    }

    public String getShelfLocation() {
        return shelfLocation;
    }

    public void setShelfLocation(String shelfLocation) {
        this.shelfLocation = shelfLocation;
    }

    public int getPageCount() {
        return pageCount;
    }

    public void setPageCount(int pageCount) {
        this.pageCount = pageCount;
    }

    // Polymorphism — different display for PrintedBook
    @Override
    public String displayInfo() {
        return "Printed Book: " + getTitle() + " by " + getAuthor()
                + " | Shelf: " + shelfLocation + " | Pages: " + pageCount;
    }

    @Override
    public String getTypeLabel() {
        return "Printed Book";
    }

    // Extends base toFileString with extra printed fields
    @Override
    public String toFileString() {
        return super.toFileString() + "|" + shelfLocation + "|" + pageCount;
    }
}
