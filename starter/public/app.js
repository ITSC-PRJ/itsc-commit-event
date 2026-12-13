const form = document.querySelector('form');
const input = document.querySelector('input');
const button = document.querySelector('button');
const statusLine = document.querySelector('[role=status]');
const list = document.querySelector('ul');

async function update(event) {
  event?.preventDefault();
  button.disabled = true;
  input.readOnly = true;
  statusLine.textContent = 'Đang tải…';
  let saved = false;
  try {
    if (event) {
      const response = await fetch('/api/tasks', {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify({ title: input.value })
      });
      if (!response.ok) throw new Error((await response.json()).error);
      saved = true;
      form.reset();
    }
    const response = await fetch('/api/tasks');
    if (!response.ok) throw new Error('Không tải được danh sách.');
    const tasks = await response.json();
    list.replaceChildren(...tasks.map(task => {
      const item = document.createElement('li');
      item.textContent = task.title;
      return item;
    }));
    statusLine.textContent = tasks.length + ' công việc';
  } catch (error) {
    statusLine.textContent = saved ? 'Đã lưu. Tải lại trang để xem.' : error.message;
  } finally {
    button.disabled = false;
    input.readOnly = false;
  }
}

form.addEventListener('submit', update);
update();
