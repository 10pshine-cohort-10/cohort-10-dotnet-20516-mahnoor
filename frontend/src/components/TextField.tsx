import { useId, type InputHTMLAttributes } from 'react';
import { Icon, type IconName } from './Icon';

interface Props extends Omit<InputHTMLAttributes<HTMLInputElement>, 'className'> {
  label: string;
  icon?: IconName;
  error?: string;
}

export function TextField({ label, icon, error, id, ...input }: Props) {
  const fallbackId = useId();
  const inputId = id ?? fallbackId;
  const errorId = `${inputId}-error`;
  return (
    <div className="field">
      <label htmlFor={inputId}>{label}</label>
      <span className="input-wrap">
        {icon ? <Icon name={icon} /> : null}
        <input
          {...input}
          id={inputId}
          className={icon ? 'input has-icon' : 'input'}
          aria-invalid={error ? true : undefined}
          aria-describedby={error ? errorId : undefined}
        />
      </span>
      {error ? (
        <p className="field-error" id={errorId}>
          {error}
        </p>
      ) : null}
    </div>
  );
}
