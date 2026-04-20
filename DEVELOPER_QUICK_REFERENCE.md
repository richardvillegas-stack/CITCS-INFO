# Developer Quick Reference Guide

## 🎯 Quick Navigation

### Files Modified
1. `src/components/OrganizationFilter.tsx` - Modern dropdown component
2. `src/pages/AdminOrganizations.tsx` - Modern admin interface
3. `src/pages/Organizations.tsx` - Modern public interface

### Files Unchanged
- `src/lib/organizationCategories.ts` - Data unchanged, already had 5 orgs
- Backend API routes - No changes needed
- Database schema - No changes needed

---

## 🎨 Tailwind CSS Utilities Reference

### Commonly Used Classes

```tsx
// Spacing
px-4 py-2.5     // Padding horizontal 16px, vertical 10px
space-y-5       // Vertical gap 20px between children
gap-3           // Horizontal gap 12px

// Typography
text-sm font-semibold    // 12px, weight 600
text-base font-medium    // 16px, weight 500
text-lg font-bold        // 18px, weight 700

// Colors
bg-white dark:bg-gray-800              // White light, gray-800 dark
text-gray-900 dark:text-white          // Dark text, white dark mode
border-gray-200 dark:border-gray-700   // Light border, dark border

// Borders & Shadows
border-2 rounded-xl         // 2px border, 12px radius
shadow-md hover:shadow-lg   // Medium shadow, large on hover

// Layout
flex items-center gap-3     // Flex row, center items, 12px gap
grid grid-cols-4 gap-6      // 4 column grid, 24px gap
max-w-2xl mx-auto           // Max width 672px, center

// Transitions
transition-all duration-200     // All properties, 200ms
transition-transform duration-300 // Transform only, 300ms

// States
hover:bg-gray-300           // Hover background
focus:ring-4 focus:ring-teal-100 // Focus ring
active:scale-95             // Active: scale to 95%
disabled:opacity-50         // Disabled: 50% opacity

// Responsive
md:grid-cols-2 lg:grid-cols-3  // 2 cols @640px, 3 cols @1024px
hidden sm:inline               // Hidden mobile, visible @640px+
```

---

## 🔧 Component Snippets

### Modern Dropdown

```tsx
<div className="relative">
  <select
    className="w-full px-4 py-2.5 pr-10 bg-white dark:bg-gray-700 
               border-2 border-gray-200 dark:border-gray-600 rounded-lg 
               text-gray-900 dark:text-white font-medium transition-all 
               duration-200 focus:outline-none focus:border-teal-500 
               focus:ring-4 focus:ring-teal-100 dark:focus:ring-teal-900/30 
               cursor-pointer appearance-none hover:border-gray-300"
    value={value}
    onChange={handleChange}
  >
    <option value="">Select an option</option>
    {options.map(opt => <option key={opt}>{opt}</option>)}
  </select>
  <ChevronDown className="absolute right-3 top-1/2 -translate-y-1/2 
                         w-5 h-5 text-gray-500 pointer-events-none" />
</div>
```

### Modern Button Group

```tsx
<div className="flex gap-3">
  <button className="flex-1 px-6 py-2.5 rounded-lg font-semibold 
                    transition-all duration-200 
                    bg-gradient-to-r from-teal-500 to-teal-600 
                    text-white hover:shadow-lg 
                    hover:from-teal-600 hover:to-teal-700 active:scale-95">
    Create
  </button>
  <button className="flex-1 px-6 py-2.5 rounded-lg font-semibold 
                    transition-all duration-200 
                    bg-gray-200 dark:bg-gray-700 
                    text-gray-800 dark:text-white 
                    hover:bg-gray-300 dark:hover:bg-gray-600 active:scale-95">
    Cancel
  </button>
</div>
```

### Modern Card

```tsx
<div className="group overflow-hidden rounded-xl border-2 border-gray-200 
               dark:border-gray-700 bg-white dark:bg-gray-800 
               shadow-md transition-all duration-300 
               hover:shadow-lg hover:border-teal-300 
               dark:hover:border-teal-600">
  
  {/* Image */}
  <div className="aspect-square overflow-hidden bg-gray-200">
    <img src={img} alt={name} 
         className="w-full h-full object-cover 
                   transition-transform duration-500 
                   group-hover:scale-110" />
  </div>
  
  {/* Content */}
  <div className="p-4">
    <h3 className="font-bold text-gray-900 dark:text-white">{name}</h3>
    <p className="text-sm text-teal-600 dark:text-teal-400">{position}</p>
  </div>
  
  {/* Actions */}
  <div className="absolute top-3 right-3 flex gap-2 
                 opacity-0 group-hover:opacity-100 transition-opacity">
    <button className="p-2 bg-teal-500 hover:bg-teal-600 text-white 
                      rounded-lg transition-all shadow-md hover:shadow-lg">
      <Edit2 size={16} />
    </button>
  </div>
</div>
```

### Modern Alert

```tsx
{/* Error */}
<div className="p-4 rounded-lg border-l-4 border-red-500 
               bg-red-50 dark:bg-red-900/20">
  <div className="flex items-start gap-3">
    <AlertCircle size={20} className="text-red-500 flex-shrink-0 mt-0.5" />
    <div className="flex-1">
      <p className="font-semibold text-red-800 dark:text-red-300 text-sm">
        Error
      </p>
      <p className="text-red-700 dark:text-red-400 text-sm mt-1">
        {error}
      </p>
    </div>
    <button onClick={dismiss} className="text-red-500 hover:text-red-700">
      <X size={18} />
    </button>
  </div>
</div>

{/* Success */}
<div className="p-4 rounded-lg border-l-4 border-teal-500 
               bg-teal-50 dark:bg-teal-900/20">
  <div className="flex items-start gap-3">
    <Check size={20} className="text-teal-500 flex-shrink-0 mt-0.5" />
    <div className="flex-1">
      <p className="font-semibold text-teal-800 dark:text-teal-300 text-sm">
        Success
      </p>
      <p className="text-teal-700 dark:text-teal-400 text-sm mt-1">
        {success}
      </p>
    </div>
  </div>
</div>
```

---

## 🎬 Animation Snippets

### Fade In & Translate

```css
@keyframes slideDown {
  from {
    opacity: 0;
    transform: translateY(-10px);
  }
  to {
    opacity: 1;
    transform: translateY(0);
  }
}

Class: animate-slideDown
Duration: 300ms
```

### Spin Animation

```tsx
<div className="animate-spin rounded-full h-12 w-12 
                border-4 border-gray-200 dark:border-gray-700 
                border-t-teal-500 dark:border-t-teal-400"></div>
```

### Hover Lift

```tsx
className="transition-all duration-300 hover:-translate-y-1"
```

### Scale Transform

```tsx
className="transition-all duration-200 active:scale-95"
```

---

## 🔄 Common Patterns

### Form Field

```tsx
<div>
  <label className="block text-sm font-semibold 
                   text-gray-700 dark:text-gray-300 mb-2">
    Field Name <span className="text-red-500">*</span>
  </label>
  <input
    type="text"
    placeholder="Help text..."
    className="w-full px-4 py-2.5 border-2 border-gray-200 
              dark:border-gray-600 rounded-lg bg-white 
              dark:bg-gray-700 text-gray-900 dark:text-white 
              font-medium transition-all duration-200 
              focus:outline-none focus:border-teal-500 
              focus:ring-4 focus:ring-teal-100 
              dark:focus:ring-teal-900/30"
    value={value}
    onChange={handleChange}
    required
  />
</div>
```

### Conditional Styling

```tsx
// Disabled Select
<select
  className={`transition-all ${
    isDisabled
      ? "opacity-50 cursor-not-allowed bg-gray-100 dark:bg-gray-700"
      : "bg-white dark:bg-gray-700 cursor-pointer hover:border-gray-300"
  }`}
  disabled={isDisabled}
>
</select>

// Active Button
<button
  className={`transition-all ${
    isActive
      ? "bg-teal-500 text-white shadow-lg scale-105"
      : "bg-gray-100 text-gray-700 hover:bg-gray-200"
  }`}
>
</button>
```

### Grid Responsive

```tsx
<div className="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-3 gap-6">
  {items.map(item => (
    <div key={item.id}>
      {/* Card content */}
    </div>
  ))}
</div>
```

---

## 🎯 State Management Patterns

### Filter State with URL Persistence

```tsx
const [searchParams, setSearchParams] = useSearchParams();
const [selectedOrg, setSelectedOrg] = useState(
  searchParams.get("org") || "All"
);

const handleOrgChange = (org: string) => {
  setSelectedOrg(org);
  const params = new URLSearchParams();
  if (org !== "All") params.set("org", org);
  setSearchParams(params);
};
```

### Form State with Dynamic Updates

```tsx
const [formData, setFormData] = useState({
  name: "",
  organization: "",
  position: "",
});

const [orgPositions, setOrgPositions] = useState<string[]>([]);

const handleOrgChange = (org: string) => {
  setFormData({ ...formData, organization: org, position: "" });
  setOrgPositions(getPositionsForOrganization(org));
};
```

### Alert Dismissal

```tsx
const [error, setError] = useState("");

useEffect(() => {
  if (error) {
    const timer = setTimeout(() => setError(""), 3000);
    return () => clearTimeout(timer);
  }
}, [error]);
```

---

## 🧪 Testing Commands

```bash
# Build and check for errors
npm run build

# Start dev server
npm run dev

# Run TypeScript check
npx tsc --noEmit

# Format code
npm run format

# Lint code
npm run lint
```

---

## 📱 Responsive Breakpoints

```
Mobile:   0px - 639px   (flex, single column)
Tablet:   640px - 1023px (md: 2-col grid)
Desktop:  1024px+       (lg: 3-4 col grid)

Classes:
sm: 640px
md: 768px
lg: 1024px
xl: 1280px
2xl: 1536px
```

---

## 💡 Pro Tips

### Dark Mode Classes

```tsx
// Colors
bg-white dark:bg-gray-800
text-gray-900 dark:text-white
border-gray-200 dark:border-gray-700

// Opacity
dark:opacity-50
dark:disabled:opacity-30
dark:hover:opacity-80
```

### Accessibility

```tsx
// Always pair inputs with labels
<label htmlFor="name">Name</label>
<input id="name" />

// Focus indicators
focus:outline-none focus:ring-4 focus:ring-teal-100

// ARIA for alerts
<div role="alert" aria-live="polite">
  {message}
</div>
```

### Performance

```tsx
// Use GPU-accelerated transforms
transform translate-y group-hover:scale-110

// Avoid expensive calculations in render
const filtered = useMemo(() => 
  items.filter(...), [items, filter]
);

// Memoize callbacks
const handleChange = useCallback((e) => {...}, [deps]);
```

### Maintainability

```tsx
// Extract common classes to const
const INPUT_CLASSES = "w-full px-4 py-2.5 border-2 rounded-lg...";

// Use semantic HTML
<button type="submit">Create</button>
<section aria-label="Officers">
<nav role="navigation">

// Comment complex logic
// Reset position when org changes to prevent invalid combinations
```

---

## 🐛 Common Issues & Solutions

### Dropdown not styled

```tsx
// ❌ Wrong
<select style={{...}}>

// ✅ Correct
<select className="w-full px-4 py-2.5 border-2 rounded-lg...">
```

### Modal overflow on mobile

```tsx
// ✅ Solution
max-h-[calc(90vh-160px)] overflow-y-auto
```

### Focus ring not visible

```tsx
// ✅ Solution
focus:outline-none focus:ring-4 focus:ring-teal-100
```

### Dark mode not working

```tsx
// Check tailwind.config.ts
module.exports = {
  darkMode: 'class',
  // ...
}
```

---

## 📚 Reference URLs

### Tailwind CSS
- [Tailwind Docs](https://tailwindcss.com)
- [Spacing Scale](https://tailwindcss.com/docs/spacing)
- [Colors](https://tailwindcss.com/docs/colors)
- [Dark Mode](https://tailwindcss.com/docs/dark-mode)

### React
- [React Hooks](https://react.dev/reference/react)
- [useSearchParams](https://react-router.org/hooks/use-search-params)
- [useState](https://react.dev/reference/react/useState)

### Icons
- [Lucide React Icons](https://lucide.dev)

### Accessibility
- [WCAG 2.1](https://www.w3.org/WAI/WCAG21/quickref/)
- [ARIA Authoring](https://www.w3.org/WAI/ARIA/apg/)

---

## ✅ Checklist for New Features

When adding new components, verify:

```
[ ] TypeScript types defined
[ ] Tailwind classes used (no inline styles)
[ ] Dark mode color variants included
[ ] Responsive classes added (sm:, md:, lg:)
[ ] Focus states defined
[ ] Hover states for interactive elements
[ ] ARIA labels/roles added
[ ] Keyboard navigation works
[ ] Error state styling
[ ] Loading state styling
[ ] Empty state handled
```

---

## 🚀 Deployment Checklist

```
[ ] All tests passing
[ ] No TypeScript errors
[ ] No console warnings
[ ] Responsive on all devices
[ ] Dark mode working
[ ] Keyboard navigation working
[ ] Images loading correctly
[ ] API calls working
[ ] Filters persisting in URL
[ ] Modal opening/closing properly
[ ] Form validation working
[ ] Error messages displaying
[ ] Success messages displaying
[ ] Delete confirmation showing
[ ] Edited data persisting
[ ] New data saved correctly
```

---

*Last updated: February 22, 2026*
