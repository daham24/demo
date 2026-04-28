<%-- index.jsp (place in webapp root) --%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8"/>
    <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
    <title>Dashboard — LibraryMS</title>
    <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="bg-gray-50 min-h-screen">

<jsp:include page="/views/shared/navbar.jsp"/>

<div class="max-w-7xl mx-auto px-6 py-10">

    <%-- Welcome --%>
    <div class="mb-10">
        <h1 class="text-3xl font-semibold text-gray-900">Welcome back, Admin</h1>
        <p class="text-gray-500 mt-1">Here's an overview of your library system.</p>
    </div>

    <%-- Quick Stats --%>
    <div class="grid grid-cols-2 md:grid-cols-4 gap-4 mb-10">
        <div class="bg-white rounded-xl border border-gray-100 p-5">
            <div class="w-9 h-9 bg-indigo-50 rounded-lg flex items-center justify-center mb-3">
                <svg class="w-5 h-5 text-indigo-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="1.5"
                          d="M12 6.253v13m0-13C10.832 5.477 9.246 5 7.5 5S4.168 5.477 3 6.253v13C4.168 18.477 5.754 18 7.5 18s3.332.477 4.5 1.253m0-13C13.168 5.477 14.754 5 16.5 5c1.746 0 3.332.477 4.5 1.253v13C19.832 18.477 18.246 18 16.5 18c-1.746 0-3.332.477-4.5 1.253"></path>
                </svg>
            </div>
            <p class="text-2xl font-semibold text-gray-900">—</p>
            <p class="text-sm text-gray-500 mt-0.5">Total Books</p>
        </div>
        <div class="bg-white rounded-xl border border-gray-100 p-5">
            <div class="w-9 h-9 bg-amber-50 rounded-lg flex items-center justify-center mb-3">
                <svg class="w-5 h-5 text-amber-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="1.5"
                          d="M16 7a4 4 0 11-8 0 4 4 0 018 0zM12 14a7 7 0 00-7 7h14a7 7 0 00-7-7z"></path>
                </svg>
            </div>
            <p class="text-2xl font-semibold text-gray-900">—</p>
            <p class="text-sm text-gray-500 mt-0.5">Authors</p>
        </div>
        <div class="bg-white rounded-xl border border-gray-100 p-5">
            <div class="w-9 h-9 bg-emerald-50 rounded-lg flex items-center justify-center mb-3">
                <svg class="w-5 h-5 text-emerald-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="1.5"
                          d="M17 20h5v-2a3 3 0 00-5.356-1.857M17 20H7m10 0v-2c0-.656-.126-1.283-.356-1.857M7 20H2v-2a3 3 0 015.356-1.857M7 20v-2c0-.656.126-1.283.356-1.857m0 0a5.002 5.002 0 019.288 0M15 7a3 3 0 11-6 0 3 3 0 016 0z"></path>
                </svg>
            </div>
            <p class="text-2xl font-semibold text-gray-900">—</p>
            <p class="text-sm text-gray-500 mt-0.5">Users</p>
        </div>
        <div class="bg-white rounded-xl border border-gray-100 p-5">
            <div class="w-9 h-9 bg-purple-50 rounded-lg flex items-center justify-center mb-3">
                <svg class="w-5 h-5 text-purple-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="1.5"
                          d="M8 12h.01M12 12h.01M16 12h.01M21 12c0 4.418-4.03 8-9 8a9.863 9.863 0 01-4.255-.949L3 20l1.395-3.72C3.512 15.042 3 13.574 3 12c0-4.418 4.03-8 9-8s9 3.582 9 8z"></path>
                </svg>
            </div>
            <p class="text-2xl font-semibold text-gray-900">—</p>
            <p class="text-sm text-gray-500 mt-0.5">Reviews</p>
        </div>
    </div>

    <%-- Quick Actions --%>
    <h2 class="text-lg font-semibold text-gray-900 mb-4">Quick Actions</h2>
    <div class="grid grid-cols-1 md:grid-cols-3 gap-4">

        <a href="${pageContext.request.contextPath}/books/list"
           class="bg-white rounded-xl border border-gray-100 p-6 hover:shadow-sm transition-all group">
            <div class="w-10 h-10 bg-indigo-50 rounded-lg flex items-center justify-center mb-4 group-hover:bg-indigo-100 transition-colors">
                <svg class="w-5 h-5 text-indigo-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="1.5"
                          d="M12 6.253v13m0-13C10.832 5.477 9.246 5 7.5 5S4.168 5.477 3 6.253v13C4.168 18.477 5.754 18 7.5 18s3.332.477 4.5 1.253m0-13C13.168 5.477 14.754 5 16.5 5c1.746 0 3.332.477 4.5 1.253v13C19.832 18.477 18.246 18 16.5 18c-1.746 0-3.332.477-4.5 1.253"></path>
                </svg>
            </div>
            <h3 class="font-semibold text-gray-900 mb-1">Manage Books</h3>
            <p class="text-sm text-gray-500">Add, edit or remove books from the catalog</p>
        </a>

        <a href="${pageContext.request.contextPath}/authors/list"
           class="bg-white rounded-xl border border-gray-100 p-6 hover:shadow-sm transition-all group">
            <div class="w-10 h-10 bg-amber-50 rounded-lg flex items-center justify-center mb-4 group-hover:bg-amber-100 transition-colors">
                <svg class="w-5 h-5 text-amber-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="1.5"
                          d="M16 7a4 4 0 11-8 0 4 4 0 018 0zM12 14a7 7 0 00-7 7h14a7 7 0 00-7-7z"></path>
                </svg>
            </div>
            <h3 class="font-semibold text-gray-900 mb-1">Manage Authors</h3>
            <p class="text-sm text-gray-500">Register and manage library authors</p>
        </a>

        <a href="${pageContext.request.contextPath}/reviews/list"
           class="bg-white rounded-xl border border-gray-100 p-6 hover:shadow-sm transition-all group">
            <div class="w-10 h-10 bg-purple-50 rounded-lg flex items-center justify-center mb-4 group-hover:bg-purple-100 transition-colors">
                <svg class="w-5 h-5 text-purple-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="1.5"
                          d="M8 12h.01M12 12h.01M16 12h.01M21 12c0 4.418-4.03 8-9 8a9.863 9.863 0 01-4.255-.949L3 20l1.395-3.72C3.512 15.042 3 13.574 3 12c0-4.418 4.03-8 9-8s9 3.582 9 8z"></path>
                </svg>
            </div>
            <h3 class="font-semibold text-gray-900 mb-1">Moderate Reviews</h3>
            <p class="text-sm text-gray-500">View and moderate user book reviews</p>
        </a>
    </div>
</div>
</body>
</html>
