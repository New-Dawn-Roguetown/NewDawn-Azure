import type { ReactNode } from 'react';
import { Box, Button, Stack } from 'tgui-core/components';
import { classes } from 'tgui-core/react';

import type { NamedEntry } from './types';

type PillProps = {
  children: ReactNode;
  disabled?: boolean;
  onClick?: () => void;
  selected?: boolean;
  tooltip?: string;
  variant?: 'extreme';
};

export const Pill = (props: PillProps) => {
  const { children, disabled, onClick, selected, tooltip, variant } = props;

  return (
    <Button
      className={classes([
        'ErpPanel__pill',
        variant && `ErpPanel__pill--${variant}`,
      ])}
      disabled={disabled}
      onClick={onClick}
      selected={selected}
      tooltip={tooltip}
    >
      {children}
    </Button>
  );
};

type ChoiceRowProps = {
  disabled?: boolean;
  onSelect: (id: string) => void;
  options: NamedEntry[];
  selected: string;
};

export const ChoiceRow = (props: ChoiceRowProps) => {
  const { disabled, onSelect, options, selected } = props;

  return (
    <Box className="ErpPanel__choices">
      {options.map((option) => (
        <Pill
          key={option.id}
          disabled={disabled}
          selected={option.id === selected}
          onClick={() => onSelect(option.id)}
        >
          {option.name}
        </Pill>
      ))}
    </Box>
  );
};

type StepperProps = {
  disabled?: boolean;
  format?: (value: number) => string;
  max: number;
  min: number;
  onChange: (value: number) => void;
  step?: number;
  value: number;
};

export const Stepper = (props: StepperProps) => {
  const { disabled, format, max, min, onChange, step = 1, value } = props;

  const change = (direction: number) => {
    const next = Math.round((value + direction * step) * 10) / 10;
    onChange(Math.min(max, Math.max(min, next)));
  };

  return (
    <Box className="ErpPanel__stepper">
      <Button
        disabled={disabled || value <= min}
        icon="chevron-left"
        onClick={() => change(-1)}
      />
      <span className="ErpPanel__stepperValue">
        {format ? format(value) : value}
      </span>
      <Button
        disabled={disabled || value >= max}
        icon="chevron-right"
        onClick={() => change(1)}
      />
    </Box>
  );
};

type NamedStepperProps = {
  disabled?: boolean;
  names: string[];
  onChange: (value: number) => void;
  value: number;
};

export const NamedStepper = (props: NamedStepperProps) => {
  const { disabled, names, onChange, value } = props;

  return (
    <Stepper
      disabled={disabled}
      format={(current) => names[current - 1] ?? String(current)}
      max={names.length}
      min={1}
      onChange={onChange}
      value={value}
    />
  );
};

type MeterProps = {
  label: string;
  onClick?: () => void;
  tone?: 'lust' | 'pain';
  value: number;
};

export const Meter = (props: MeterProps) => {
  const { label, onClick, tone = 'lust', value } = props;
  const percent = Math.min(100, Math.max(0, Math.round(value)));

  return (
    <div
      className={classes([
        'ErpPanel__meter',
        `ErpPanel__meter--${tone}`,
        onClick && 'ErpPanel__meter--clickable',
      ])}
      onClick={onClick}
    >
      <div className="ErpPanel__meterFill" style={{ width: `${percent}%` }} />
      <div className="ErpPanel__meterText">
        <span>{label}</span>
        <span>{percent}%</span>
      </div>
    </div>
  );
};

type FieldProps = {
  children: ReactNode;
  label: string;
};

export const Field = (props: FieldProps) => (
  <Stack align="center" className="ErpPanel__field">
    <Stack.Item className="ErpPanel__fieldLabel">{props.label}</Stack.Item>
    <Stack.Item grow>{props.children}</Stack.Item>
  </Stack>
);

export const getName = (entries: NamedEntry[], id: string) =>
  entries.find((entry) => entry.id === id)?.name ?? id;
