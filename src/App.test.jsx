import { render, screen } from '@testing-library/react';
import App from './App';

test('muestra la página de la demo', () => {
  render(<App />);
  expect(screen.getByRole('heading', { level: 1 })).toHaveTextContent('Kubernetes con React + Docker');
});
