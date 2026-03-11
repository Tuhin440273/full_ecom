import re

file_path = "d:/Laravel/My-Projects/ecom-batch4/resources/views/website/home/index.blade.php"
with open(file_path, "r", encoding="utf-8") as f:
    content = f.read()

# Target the end of the problematic section
# We expect 3 </div> tags before </section> to close col-lg-8, row, and container.
# Currently there are only 2 or 3 in various states.

# Let's find the tab-content and its closing
# Then ensure col-lg-8, row, container, section are all closed.

# Find the end of the category section
pattern = r'(@foreach\s*\(\$categories as \$key => \$category\)\s*(?:.|\n)*?@endforeach\s*</div>\s*</div>\s*</div>\s*)(?=</section>)'

# If the above doesn't match, let's try a more robust one
# We want to insert a </div> before </section> if it's missing.

# Actually, let's just count divs from the start of the section.
section_start = content.find('<section class="gap no-top">')
if section_start != -1:
    section_end = content.find('</section>', section_start)
    section_content = content[section_start:section_end]
    open_divs = section_content.count('<div')
    close_divs = section_content.count('</div')
    
    print(f"Open divs: {open_divs}, Close divs: {close_divs}")
    
    if open_divs > close_divs:
        diff = open_divs - close_divs
        missing = "    </div>\n" * diff
        new_content = content[:section_end] + missing + content[section_end:]
        with open(file_path, "w", encoding="utf-8") as f:
            f.write(new_content)
        print(f"Added {diff} missing divs.")
    else:
        print("No missing divs found in section.")
else:
    print("Section not found.")
