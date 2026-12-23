// ضع بيانات مشروع Supabase هنا بعد إنشاء المشروع من لوحة Supabase.
// لا تضع service_role key في المتصفح؛ استخدم anon/publishable key فقط.
window.SUPABASE_CONFIG = {
  url: "https://YOUR_PROJECT.supabase.co",
  anonKey: "YOUR_SUPABASE_PUBLISHABLE_OR_ANON_KEY"
};

// اختياري: فعّل المكتبة في index.html ثم استخدم هذا الملف للاتصال.
// const { createClient } = supabase;
// window.supabaseClient = createClient(SUPABASE_CONFIG.url, SUPABASE_CONFIG.anonKey);
