
import js from '@eslint/js';
import globals from 'globals';

export default [
    {
        ignores: ['node_modules/**', 'dist/**', 'coverage/**']
    },
    js.configs.recommended,
    {
        files: ['src/**/*.js', 'tests/**/*.js'],
        languageOptions: {
            ecmaVersion: 'latest',
            sourceType: 'commonjs',
            globals: globals.node
        }
    },
    {
        files: ['tests/**/*.js'],
        languageOptions: {
            globals: globals.jest
        }
    } 
];
