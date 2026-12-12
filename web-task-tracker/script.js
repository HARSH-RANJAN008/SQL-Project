const STORAGE_KEY = 'little-list-tasks';
const form = document.querySelector('#task-form');
const input = document.querySelector('#task-input');
const list = document.querySelector('#task-list');
const emptyState = document.querySelector('#empty-state');
const count = document.querySelector('#task-count');
const remaining = document.querySelector('#remaining');
const clearButton = document.querySelector('#clear-completed');
const filterButtons = [...document.querySelectorAll('.filter')];
let tasks = loadTasks();
let currentFilter = 'all';

document.querySelector('#today').textContent = new Intl.DateTimeFormat(undefined, {
  weekday: 'short', month: 'short', day: 'numeric'
}).format(new Date());

function loadTasks() {
  try {
    const saved = JSON.parse(localStorage.getItem(STORAGE_KEY) || '[]');
    return Array.isArray(saved) ? saved.filter(task => task && typeof task.text === 'string') : [];
  } catch {
    return [];
  }
}

function saveTasks() {
  localStorage.setItem(STORAGE_KEY, JSON.stringify(tasks));
}

function render() {
  const visibleTasks = tasks.filter(task => {
    if (currentFilter === 'active') return !task.completed;
    if (currentFilter === 'completed') return task.completed;
    return true;
  });
  const openCount = tasks.filter(task => !task.completed).length;
  list.replaceChildren();
  visibleTasks.forEach(task => {
    const item = document.createElement('li');
    item.className = `task-item${task.completed ? ' completed' : ''}`;

    const toggle = document.createElement('button');
    toggle.className = 'check-button';
    toggle.type = 'button';
    toggle.setAttribute('aria-label', `${task.completed ? 'Mark' : 'Complete'} ${task.text}`);
    toggle.setAttribute('aria-pressed', String(task.completed));
    toggle.textContent = task.completed ? '✓' : '';
    toggle.addEventListener('click', () => {
      tasks = tasks.map(entry => entry.id === task.id ? {...entry, completed: !entry.completed} : entry);
      saveTasks(); render();
    });

    const text = document.createElement('span');
    text.className = 'task-text';
    text.textContent = task.text;

    const remove = document.createElement('button');
    remove.className = 'delete-button';
    remove.type = 'button';
    remove.setAttribute('aria-label', `Delete ${task.text}`);
    remove.textContent = '×';
    remove.addEventListener('click', () => {
      tasks = tasks.filter(entry => entry.id !== task.id);
      saveTasks(); render();
    });

    item.append(toggle, text, remove);
    list.append(item);
  });
  count.textContent = tasks.length;
  remaining.textContent = tasks.length === 0 ? 'Nothing on your list yet' :
    openCount === 0 ? 'Everything is done — nice work!' : `${openCount} ${openCount === 1 ? 'task' : 'tasks'} left`;
  emptyState.hidden = visibleTasks.length !== 0;
  clearButton.hidden = !tasks.some(task => task.completed);
}

form.addEventListener('submit', event => {
  event.preventDefault();
  const text = input.value.trim();
  if (!text) return;
  tasks.unshift({id: crypto.randomUUID(), text, completed: false});
  saveTasks();
  currentFilter = 'all';
  filterButtons.forEach(button => {
    const active = button.dataset.filter === currentFilter;
    button.classList.toggle('active', active);
    button.setAttribute('aria-pressed', String(active));
  });
  input.value = '';
  render();
  input.focus();
});

filterButtons.forEach(button => button.addEventListener('click', () => {
  currentFilter = button.dataset.filter;
  filterButtons.forEach(option => {
    const active = option === button;
    option.classList.toggle('active', active);
    option.setAttribute('aria-pressed', String(active));
  });
  render();
}));

clearButton.addEventListener('click', () => {
  tasks = tasks.filter(task => !task.completed);
  saveTasks(); render();
});

render();
