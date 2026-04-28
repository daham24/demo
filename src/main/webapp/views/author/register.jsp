<%-- views/author/register.jsp --%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8"/>
  <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
  <title>Add Author — LibraryMS</title>
  <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="bg-gray-50 min-h-screen">

<jsp:include page="/views/shared/navbar.jsp"/>

<div class="max-w-2xl mx-auto px-6 py-10">

  <div class="flex items-center gap-2 text-sm text-gray-500 mb-6">
    <a href="${pageContext.request.contextPath}/authors/list" class="hover:text-gray-900 transition-colors">Authors</a>
    <span>/</span>
    <span class="text-gray-900 font-medium">Register Author</span>
  </div>

  <div class="bg-white rounded-2xl border border-gray-100 p-8">
    <h1 class="text-xl font-semibold text-gray-900 mb-1">Register New Author</h1>
    <p class="text-sm text-gray-500 mb-8">Add an author to the library system.</p>

    <form action="${pageContext.request.contextPath}/authors/register" method="post">

      <%-- Author Type Toggle --%>
      <div class="mb-6">
        <label class="block text-sm font-medium text-gray-700 mb-2">Author Type</label>
        <div class="flex rounded-lg border border-gray-200 p-1 bg-gray-50 gap-1">
          <label class="flex-1 cursor-pointer">
            <input type="radio" name="type" value="permanent" class="sr-only" checked onchange="toggleAuthorType('permanent')"/>
            <span id="lbl-permanent"
                  class="block text-center py-2 px-4 rounded-md text-sm font-medium bg-white text-gray-900 shadow-sm transition-all">
                                Permanent
                            </span>
          </label>
          <label class="flex-1 cursor-pointer">
            <input type="radio" name="type" value="guest" class="sr-only" onchange="toggleAuthorType('guest')"/>
            <span id="lbl-guest"
                  class="block text-center py-2 px-4 rounded-md text-sm font-medium text-gray-500 transition-all">
                                Guest
                            </span>
          </label>
        </div>
      </div>

      <%-- Common Fields --%>
      <div class="grid grid-cols-2 gap-4 mb-4">
        <div class="col-span-2">
          <label class="block text-sm font-medium text-gray-700 mb-1">Full Name <span class="text-red-500">*</span></label>
          <input type="text" name="name" required placeholder="e.g. George Orwell"
                 class="w-full px-4 py-2.5 rounded-lg border border-gray-200 text-sm focus:outline-none focus:ring-2 focus:ring-indigo-500"/>
        </div>
        <div>
          <label class="block text-sm font-medium text-gray-700 mb-1">Email <span class="text-red-500">*</span></label>
          <input type="email" name="email" required placeholder="author@email.com"
                 class="w-full px-4 py-2.5 rounded-lg border border-gray-200 text-sm focus:outline-none focus:ring-2 focus:ring-indigo-500"/>
        </div>
        <div>
          <label class="block text-sm font-medium text-gray-700 mb-1">Books Written</label>
          <input type="text" name="booksWritten" placeholder="1984:Animal Farm (colon-separated)"
                 class="w-full px-4 py-2.5 rounded-lg border border-gray-200 text-sm focus:outline-none focus:ring-2 focus:ring-indigo-500"/>
        </div>
        <div class="col-span-2">
          <label class="block text-sm font-medium text-gray-700 mb-1">Biography</label>
          <textarea name="bio" rows="3" placeholder="Short biography..."
                    class="w-full px-4 py-2.5 rounded-lg border border-gray-200 text-sm focus:outline-none focus:ring-2 focus:ring-indigo-500 resize-none"></textarea>
        </div>
      </div>

      <%-- Permanent Fields --%>
      <div id="permanent-fields" class="grid grid-cols-2 gap-4 mb-4">
        <div>
          <label class="block text-sm font-medium text-gray-700 mb-1">Department</label>
          <select name="department"
                  class="w-full px-4 py-2.5 rounded-lg border border-gray-200 text-sm focus:outline-none focus:ring-2 focus:ring-indigo-500 bg-white">
            <option value="Literature">Literature</option>
            <option value="Science">Science</option>
            <option value="Technology">Technology</option>
            <option value="History">History</option>
            <option value="Arts">Arts</option>
          </select>
        </div>
        <div>
          <label class="block text-sm font-medium text-gray-700 mb-1">Years Active</label>
          <input type="number" name="yearsActive" min="0" value="1"
                 class="w-full px-4 py-2.5 rounded-lg border border-gray-200 text-sm focus:outline-none focus:ring-2 focus:ring-indigo-500"/>
        </div>
      </div>

      <%-- Guest Fields --%>
      <div id="guest-fields" class="grid grid-cols-2 gap-4 mb-4 hidden">
        <div>
          <label class="block text-sm font-medium text-gray-700 mb-1">Invited By</label>
          <input type="text" name="invitedBy" placeholder="Admin name"
                 class="w-full px-4 py-2.5 rounded-lg border border-gray-200 text-sm focus:outline-none focus:ring-2 focus:ring-indigo-500"/>
        </div>
        <div>
          <label class="block text-sm font-medium text-gray-700 mb-1">Contract End Date</label>
          <input type="date" name="contractEnd"
                 class="w-full px-4 py-2.5 rounded-lg border border-gray-200 text-sm focus:outline-none focus:ring-2 focus:ring-indigo-500"/>
        </div>
      </div>

      <%-- Actions --%>
      <div class="flex items-center gap-3 pt-4 border-t border-gray-100 mt-6">
        <button type="submit"
                class="px-6 py-2.5 bg-indigo-600 text-white rounded-lg text-sm font-medium hover:bg-indigo-700 transition-colors">
          Register Author
        </button>
        <a href="${pageContext.request.contextPath}/authors/list"
           class="px-6 py-2.5 border border-gray-200 text-gray-600 rounded-lg text-sm font-medium hover:bg-gray-50 transition-colors">
          Cancel
        </a>
      </div>
    </form>
  </div>
</div>

<script>
  function toggleAuthorType(type) {
    const guestFields     = document.getElementById('guest-fields');
    const permanentFields = document.getElementById('permanent-fields');
    const lblGuest        = document.getElementById('lbl-guest');
    const lblPermanent    = document.getElementById('lbl-permanent');

    if (type === 'guest') {
      permanentFields.classList.add('hidden');
      guestFields.classList.remove('hidden');
      lblGuest.classList.add('bg-white', 'text-gray-900', 'shadow-sm');
      lblGuest.classList.remove('text-gray-500');
      lblPermanent.classList.remove('bg-white', 'text-gray-900', 'shadow-sm');
      lblPermanent.classList.add('text-gray-500');
    } else {
      guestFields.classList.add('hidden');
      permanentFields.classList.remove('hidden');
      lblPermanent.classList.add('bg-white', 'text-gray-900', 'shadow-sm');
      lblPermanent.classList.remove('text-gray-500');
      lblGuest.classList.remove('bg-white', 'text-gray-900', 'shadow-sm');
      lblGuest.classList.add('text-gray-500');
    }
  }
</script>
</body>
</html>
