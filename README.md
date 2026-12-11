# admin — المشروع الرئيسي (Root)

هذا هو المشروع الجذري الذي يشرف على جميع المشاريع المستقبلية:
ينشئها من قالب موحّد، ويسجّلها في سجلّ مركزي، ويفرض عليها نفس السياسات.

## الهيكل

```
admin/
├── CLAUDE.md                 # تعليمات الإشراف التي تُطبَّق على كل المشاريع
├── policies/standards.md     # المعايير الموحّدة (التسمية، git، الأمان)
├── registry/projects.json    # السجلّ المركزي لكل المشاريع
├── templates/project/        # القالب الذي يُنسخ لكل مشروع جديد
├── scripts/
│   ├── new-project.sh        # إنشاء مشروع جديد وتسجيله
│   ├── list-projects.sh      # عرض المشاريع المسجّلة
│   └── remove-project.sh     # أرشفة مشروع (لا يحذف الملفات)
└── projects/                 # المشاريع الفرعية تُنشأ هنا
```

## الاستخدام

```bash
./scripts/new-project.sh my-shop "متجر إلكتروني"
./scripts/list-projects.sh
./scripts/remove-project.sh my-shop
```

كل مشروع جديد يحصل على: مستودع git خاص به، `README.md`، و`CLAUDE.md`
يُحيل إلى سياسات admin، ويُسجَّل في `registry/projects.json`.
