# Lists what a screen reader finds in the diary window: role, name, text.
import gi
gi.require_version("Atspi", "2.0")
from gi.repository import Atspi
Atspi.init()
def walk(o, depth=0):
    if o is None: return
    st = o.get_state_set()
    if depth and not st.contains(Atspi.StateType.SHOWING) and o.get_role_name() not in ("application", "frame"): return
    role, name = o.get_role_name(), o.get_name() or ""
    if st.contains(Atspi.StateType.FOCUSABLE) or role in ("label", "page tab", "combo box"):
        rel = [r.get_target(0).get_name() for r in o.get_relation_set() if r.get_relation_type() == Atspi.RelationType.LABELLED_BY]
        print("%s | %s | %s%s" % (role, name, rel[0] if rel else "", " | FOCUSED" if st.contains(Atspi.StateType.FOCUSED) else ""))
    for i in range(o.get_child_count()): walk(o.get_child_at_index(i), depth + 1)
desk = Atspi.get_desktop(0)
for i in range(desk.get_child_count()):
    a = desk.get_child_at_index(i)
    if a and "diary" in (a.get_name() or "").lower(): walk(a)
