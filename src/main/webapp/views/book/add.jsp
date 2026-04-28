<%-- views/book/add.jsp --%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8"/>
    <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
    <title>Add Book — LibraryMS</title>
    <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="bg-gray-50 min-h-screen">

<jsp:include page="/views/shared/navbar.jsp"/>

<div class="max-w-2xl mx-auto px-6 py-10">

    <%-- Breadcrumb --%>
    <div class="flex items-center gap-2 text-sm text-gray-500 mb-6">
        <a href="${pageContext.request.contextPath}/books/list" class="hover:text-gray-900 transition-colors">Books</a>
        <span>/</span>
        <span class="text-gray-900 font-medium">Add New Book</span>
    </div>

    <div class="bg-white rounded-2xl border border-gray-100 p-8">
        <h1 class="text-xl font-semibold text-gray-900 mb-1">Add New Book</h1>
        <p class="text-sm text-gray-500 mb-8">Fill in the details to add a book to the catalog.</p>

        <form action="${pageContext.request.contextPath}/books/add" method="post" id="bookForm">

            <%-- Book Type Toggle --%>
            <div class="mb-6">
                <label class="block text-sm font-medium text-gray-700 mb-2">Book Type</label>
                <div class="flex rounded-lg border border-gray-200 p-1 bg-gray-50 gap-1">
                    <label class="flex-1 cursor-pointer">
                        <input type="radio" name="type" value="printed" class="sr-only" checked onchange="toggleType('printed')"/>
                        <span id="lbl-printed"
                              class="block text-center py-2 px-4 rounded-md text-sm font-medium bg-white text-gray-900 shadow-sm transition-all">
                                Printed Book
                            </span>
                    </label>
                    <label class="flex-1 cursor-pointer">
                        <input type="radio" name="type" value="ebook" class="sr-only" onchange="toggleType('ebook')"/>
                        <span id="lbl-ebook"
                              class="block text-center py-2 px-4 rounded-md text-sm font-medium text-gray-500 transition-all">
                                eBook
                            </span>
                    </label>
                </div>
            </div>

            <%-- Common Fields --%>
            <div class="grid grid-cols-2 gap-4 mb-4">
                <div class="col-span-2">
                    <label class="block text-sm font-medium text-gray-700 mb-1">Title <span class="text-red-500">*</span></label>
                    <label>
                        <input type="text" name="title" required placeholder="e.g. The Great Gatsby"
                               class="w-full px-4 py-2.5 rounded-lg border border-gray-200 text-sm focus:outline-none focus:ring-2 focus:ring-indigo-500 focus:border-transparent"/>
                    </label>
                </div>
                <div>
                    <label class="block text-sm font-medium text-gray-700 mb-1">Author <span class="text-red-500">*</span></label>
                    <label>
                        <input type="text" name="author" required placeholder="e.g. F. Scott Fitzgerald"
                               class="w-full px-4 py-2.5 rounded-lg border border-gray-200 text-sm focus:outline-none focus:ring-2 focus:ring-indigo-500 focus:border-transparent"/>
                    </label>
                </div>
                <div>
                    <label class="block text-sm font-medium text-gray-700 mb-1">Genre <span class="text-red-500">*</span></label>
                    <label>
                        <select name="genre" required
                                class="w-full px-4 py-2.5 rounded-lg border border-gray-200 text-sm focus:outline-none focus:ring-2 focus:ring-indigo-500 focus:border-transparent bg-white">
                            <option value="">Select genre</option>
                            <option value="Fiction">Fiction</option>
                            <option value="Non-Fiction">Non-Fiction</option>
                            <option value="Science">Science</option>
                            <option value="Technology">Technology</option>
                            <option value="History">History</option>
                            <option value="Biography">Biography</option>
                            <option value="Self-Help">Self-Help</option>
                            <option value="Fantasy">Fantasy</option>
                            <option value="Mystery">Mystery</option>
                        </select>
                    </label>
                </div>
                <div>
                    <label class="block text-sm font-medium text-gray-700 mb-1">ISBN <span class="text-red-500">*</span></label>
                    <label>
                        <input type="text" name="isbn" required placeholder="e.g. 9780743273565"
                               class="w-full px-4 py-2.5 rounded-lg border border-gray-200 text-sm focus:outline-none focus:ring-2 focus:ring-indigo-500 focus:border-transparent"/>
                    </label>
                </div>
                <div>
                    <label class="block text-sm font-medium text-gray-700 mb-1">Quantity <span class="text-red-500">*</span></label>
                    <label>
                        <input type="number" name="quantity" required min="0" value="1"
                               class="w-full px-4 py-2.5 rounded-lg border border-gray-200 text-sm focus:outline-none focus:ring-2 focus:ring-indigo-500 focus:border-transparent"/>
                    </label>
                </div>
            </div>

            <%-- Printed Book Fields --%>
            <div id="printed-fields" class="grid grid-cols-2 gap-4 mb-4">
                <div>
                    <label class="block text-sm font-medium text-gray-700 mb-1">Shelf Location</label>
                    <label>
                        <input type="text" name="shelfLocation" placeholder="e.g. A3-Shelf2"
                               class="w-full px-4 py-2.5 rounded-lg border border-gray-200 text-sm focus:outline-none focus:ring-2 focus:ring-indigo-500 focus:border-transparent"/>
                    </label>
                </div>
                <div>
                    <label class="block text-sm font-medium text-gray-700 mb-1">Page Count</label>
                    <label>
                        <input type="number" name="pageCount" min="1" placeholder="e.g. 281"
                               class="w-full px-4 py-2.5 rounded-lg border border-gray-200 text-sm focus:outline-none focus:ring-2 focus:ring-indigo-500 focus:border-transparent"/>
                    </label>
                </div>
            </div>

            <%-- eBook Fields --%>
            <div id="ebook-fields" class="grid grid-cols-2 gap-4 mb-4 hidden">
                <div>
                    <label class="block text-sm font-medium text-gray-700 mb-1">File Format</label>
                    <label>
                        <select name="fileFormat"
                                class="w-full px-4 py-2.5 rounded-lg border border-gray-200 text-sm focus:outline-none focus:ring-2 focus:ring-indigo-500 focus:border-transparent bg-white">
                            <option value="PDF">PDF</option>
                            <option value="EPUB">EPUB</option>
                            <option value="MOBI">MOBI</option>
                        </select>
                    </label>
                </div>
                <div>
                    <label class="block text-sm font-medium text-gray-700 mb-1">Download URL</label>
                    <label>
                        <input type="text" name="downloadUrl" placeholder="https://..."
                               class="w-full px-4 py-2.5 rounded-lg border border-gray-200 text-sm focus:outline-none focus:ring-2 focus:ring-indigo-500 focus:border-transparent"/>
                    </label>
                </div>
            </div>

            <%-- Actions --%>
            <div class="flex items-center gap-3 pt-4 border-t border-gray-100 mt-6">
                <button type="submit"
                        class="px-6 py-2.5 bg-indigo-600 text-white rounded-lg text-sm font-medium hover:bg-indigo-700 transition-colors">
                    Add Book
                </button>
                <a href="${pageContext.request.contextPath}/books/list"
                   class="px-6 py-2.5 border border-gray-200 text-gray-600 rounded-lg text-sm font-medium hover:bg-gray-50 transition-colors">
                    Cancel
                </a>
            </div>
        </form>
    </div>
</div>

<script>
    function toggleType(type) {
        const printedFields = document.getElementById('printed-fields');
        const ebookFields   = document.getElementById('ebook-fields');
        const lblPrinted    = document.getElementById('lbl-printed');
        const lblEbook      = document.getElementById('lbl-ebook');

        if (type === 'ebook') {
            printedFields.classList.add('hidden');
            ebookFields.classList.remove('hidden');
            lblEbook.classList.add('bg-white', 'text-gray-900', 'shadow-sm');
            lblEbook.classList.remove('text-gray-500');
            lblPrinted.classList.remove('bg-white', 'text-gray-900', 'shadow-sm');
            lblPrinted.classList.add('text-gray-500');
        } else {
            ebookFields.classList.add('hidden');
            printedFields.classList.remove('hidden');
            lblPrinted.classList.add('bg-white', 'text-gray-900', 'shadow-sm');
            lblPrinted.classList.remove('text-gray-500');
            lblEbook.classList.remove('bg-white', 'text-gray-900', 'shadow-sm');
            lblEbook.classList.add('text-gray-500');
        }
    }
</script>
</body>
</html>
