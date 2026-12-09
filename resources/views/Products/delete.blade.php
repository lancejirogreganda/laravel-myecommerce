<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Delete Product | PETORA</title>
    <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="bg-[#f8f9f4] text-gray-800 p-6 max-w-md mx-auto">

    <!-- HEADER -->
    <header class="flex flex-col sm:flex-row justify-between items-center gap-4 border-b pb-5 mb-8">
        <div>
            <h1 class="text-3xl font-extrabold text-[#456b50]">
                PETORA
            </h1>
            <p class="text-sm text-gray-500">Confirm Deletion</p>
        </div>
        <a href="{{ route('products.index') }}" class="bg-[#e5efdf] text-[#456b50] px-4 py-2 rounded-full text-sm font-bold hover:bg-[#456b50] hover:text-white transition">
            Cancel
        </a>
    </header>

    <section class="bg-white p-6 rounded-xl border shadow-sm text-center">
        <div class="text-4xl mb-4">🗑️</div>

        <h2 class="text-xl font-bold text-[#456b50] mb-2">Delete Product?</h2>
        <p class="text-gray-600 mb-6">
            Are you sure you want to delete <strong>{{ $product->name }}</strong>?
            <br>This action cannot be undone and the product image will be removed from storage.
        </p>

        <form method="POST"
              action="{{ route('products.destroy', $product) }}"
              class="flex flex-col sm:flex-row gap-3 justify-center">
            @csrf
            @method('DELETE')

            <button type="submit"
                    class="bg-red-500 hover:bg-red-600 text-white px-6 py-2 rounded-lg font-bold text-sm transition">
                Yes, Delete Product
            </button>

            <a href="{{ route('products.show', $product) }}"
               class="bg-[#e5efdf] text-[#456b50] px-6 py-2 rounded-lg font-bold text-sm hover:bg-[#456b50] hover:text-white transition">
                Keep Product
            </a>
        </form>
    </section>

    <!-- FOOTER -->
    <footer class="text-center border-t pt-5 text-sm text-gray-400 mt-8">
        © {{ date('Y') }} PETORA. All Rights Reserved.
    </footer>

</body>
</html>