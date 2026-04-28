<%-- views/review/submit.jsp --%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8"/>
  <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
  <title>Submit Review — LibraryMS</title>
  <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="bg-gray-50 min-h-screen">

<jsp:include page="/views/shared/navbar.jsp"/>

<div class="max-w-xl mx-auto px-6 py-10">

  <div class="flex items-center gap-2 text-sm text-gray-500 mb-6">
    <a href="${pageContext.request.contextPath}/books/list" class="hover:text-gray-900 transition-colors">Books</a>
    <span>/</span>
    <span class="text-gray-900 font-medium">Submit Review</span>
  </div>

  <div class="bg-white rounded-2xl border border-gray-100 p-8">
    <h1 class="text-xl font-semibold text-gray-900 mb-1">Submit a Review</h1>
    <p class="text-sm text-gray-500 mb-8">Share your thoughts about this book.</p>

    <form action="${pageContext.request.contextPath}/reviews/submit" method="post">
      <input type="hidden" name="bookId"   value="${bookId}"/>
      <input type="hidden" name="userId"   value="USR-DEMO"/>
      <input type="hidden" name="username" value="demo_user"/>

      <%-- Review Type --%>
      <div class="mb-6">
        <label class="block text-sm font-medium text-gray-700 mb-2">Review Type</label>
        <div class="flex rounded-lg border border-gray-200 p-1 bg-gray-50 gap-1">
          <label class="flex-1 cursor-pointer">
            <input type="radio" name="type" value="public" class="sr-only" checked onchange="toggleReviewType('public')"/>
            <span id="lbl-public"
                  class="block text-center py-2 px-4 rounded-md text-sm font-medium bg-white text-gray-900 shadow-sm transition-all">
                                Public
                            </span>
          </label>
          <label class="flex-1 cursor-pointer">
            <input type="radio" name="type" value="verified" class="sr-only" onchange="toggleReviewType('verified')"/>
            <span id="lbl-verified"
                  class="block text-center py-2 px-4 rounded-md text-sm font-medium text-gray-500 transition-all">
                                ✔ Verified
                            </span>
          </label>
        </div>
      </div>

      <%-- Star Rating --%>
      <div class="mb-5">
        <label class="block text-sm font-medium text-gray-700 mb-2">Rating <span class="text-red-500">*</span></label>
        <div class="flex gap-2" id="star-container">
          <c:forEach begin="1" end="5" var="i">
            <label class="cursor-pointer">
              <input type="radio" name="rating" value="${i}" class="sr-only" ${i == 5 ? 'checked' : ''}
                     onchange="updateStars(${i})"/>
              <span class="star text-3xl transition-colors select-none
                                    ${i <= 5 ? 'text-amber-400' : 'text-gray-300'}"
                    id="star-${i}">★</span>
            </label>
          </c:forEach>
        </div>
      </div>

      <%-- Comment --%>
      <div class="mb-5">
        <label class="block text-sm font-medium text-gray-700 mb-1">Comment <span class="text-red-500">*</span></label>
        <textarea name="comment" required rows="4"
                  placeholder="Write your honest review..."
                  class="w-full px-4 py-2.5 rounded-lg border border-gray-200 text-sm focus:outline-none focus:ring-2 focus:ring-indigo-500 resize-none"></textarea>
      </div>

      <%-- Public-specific: anonymous checkbox --%>
      <div id="public-fields" class="mb-5">
        <label class="flex items-center gap-3 cursor-pointer">
          <input type="checkbox" name="isAnonymous"
                 class="w-4 h-4 rounded border-gray-300 text-indigo-600 focus:ring-indigo-500"/>
          <span class="text-sm text-gray-700">Post anonymously</span>
        </label>
      </div>

      <%-- Verified-specific: verification code --%>
      <div id="verified-fields" class="mb-5 hidden">
        <label class="block text-sm font-medium text-gray-700 mb-1">Verification Code</label>
        <input type="text" name="verificationCode" placeholder="e.g. VRF-78291"
               class="w-full px-4 py-2.5 rounded-lg border border-gray-200 text-sm focus:outline-none focus:ring-2 focus:ring-indigo-500"/>
        <p class="text-xs text-gray-400 mt-1">Found on your borrow receipt</p>
      </div>

      <div class="flex items-center gap-3 pt-4 border-t border-gray-100 mt-4">
        <button type="submit"
                class="px-6 py-2.5 bg-indigo-600 text-white rounded-lg text-sm font-medium hover:bg-indigo-700 transition-colors">
          Submit Review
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
  function updateStars(selected) {
    for (let i = 1; i <= 5; i++) {
      const star = document.getElementById('star-' + i);
      star.classList.toggle('text-amber-400', i <= selected);
      star.classList.toggle('text-gray-300', i > selected);
    }
  }

  function toggleReviewType(type) {
    const publicFields   = document.getElementById('public-fields');
    const verifiedFields = document.getElementById('verified-fields');
    const lblPublic      = document.getElementById('lbl-public');
    const lblVerified    = document.getElementById('lbl-verified');

    if (type === 'verified') {
      publicFields.classList.add('hidden');
      verifiedFields.classList.remove('hidden');
      lblVerified.classList.add('bg-white', 'text-gray-900', 'shadow-sm');
      lblVerified.classList.remove('text-gray-500');
      lblPublic.classList.remove('bg-white', 'text-gray-900', 'shadow-sm');
      lblPublic.classList.add('text-gray-500');
    } else {
      verifiedFields.classList.add('hidden');
      publicFields.classList.remove('hidden');
      lblPublic.classList.add('bg-white', 'text-gray-900', 'shadow-sm');
      lblPublic.classList.remove('text-gray-500');
      lblVerified.classList.remove('bg-white', 'text-gray-900', 'shadow-sm');
      lblVerified.classList.add('text-gray-500');
    }
  }
</script>
</body>
</html>
