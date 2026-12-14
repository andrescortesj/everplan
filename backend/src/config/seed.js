import bcrypt from 'bcryptjs';
import pool from './db.js';

async function crearAdminInicial() {
  const correo = process.env.ADMIN_EMAIL || 'admin@everplan.local';
  const passwordPlana = process.env.ADMIN_PASSWORD || 'AdminEverplan2026*';
  const cedula = '1000000001';

  try {
    const [roles] = await pool.execute(
      'SELECT id_rol FROM roles WHERE nombre = ? LIMIT 1',
      ['ADMIN']
    );

    if (roles.length === 0) {
      throw new Error('No existe el rol ADMIN. Verifica que schema.sql y seed.sql se ejecutaron.');
    }

    const [existentes] = await pool.execute(
      'SELECT id_usuario FROM usuarios WHERE correo = ? OR cedula = ? LIMIT 1',
      [correo, cedula]
    );

    if (existentes.length > 0) {
      console.log(`El usuario ADMIN (${correo}) ya existe. No se realizaron cambios.`);
      return;
    }

    const passwordHash = await bcrypt.hash(passwordPlana, 10);

    await pool.execute(
      `INSERT INTO usuarios
        (id_rol, nombres, apellidos, cedula, fecha_nacimiento, correo, telefono, password_hash, activo)
       VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)`,
      [
        roles[0].id_rol,
        'Administrador',
        'Sistema',
        cedula,
        '1995-01-01',
        correo,
        '3000000000',
        passwordHash,
        1,
      ]
    );

    console.log('Usuario ADMIN creado correctamente:');
    console.log(`  Correo:     ${correo}`);
    console.log(`  Contraseña: ${passwordPlana}`);
  } finally {
    await pool.end();
  }
}

crearAdminInicial().catch((err) => {
  console.error('Error al ejecutar seed.js:', err.message);
  process.exit(1);
});