const express = require('express');
const router = express.Router();
const bcrypt = require('bcryptjs');
const jwt = require('jsonwebtoken');
const authController = require('../controllers/authcontrollers');
const concriege_list = require('../models/concriege');
const payment = require('../models/payment');

const { notifySessionRenewed } = require('../socket/chatSocket');
const concriege = async (req, res) => {
    try {
        const { page, limit, description ,status_available,status_payment,id,lawyer_id,avatar } = req.body; // was req.query
        const data = await concriege_list.fetchAll(req.body);
        res.json(data);
    } catch (error) {
        res.status(500).json({
            error: error.message
        });
    }
}
const concriege_data = async (req, res) => {
    try {
        const { page, limit, description ,status_available,status_payment,id,lawyer_id,avatar } = req.body; // was req.query
        const data = await concriege_list.findByData(req.body);
      
        res.json(data);
    } catch (error) {
        res.status(500).json({
            error: error.message
        });
    }
}



const register = async (req, res) => {
    try {
        const { id, user_id, subject, description, assigned_to, client_name, contact_email, contact_phone, requested_date, case_name, requested_time, created_at, updated_at, client_id, lawyer_id, lawyer_name,lawyer_price } = req.body;
        // Compress with Sharp
        var user;
        //   console.log('exist concriege',JSON.stringify(req.body));
   

    // const exist = await concriege_list.findByData(lawyer_id,client_id);
        //console.log('exist',JSON.stringify(exist));
        const exist = await concriege_list.findByData({ lawyer_id, client_id });
       
        // Update if it already exists
        if (exist) {
          const updated=  await concriege_list.update(exist.id, req.body);
          console.log('updated concriege',JSON.stringify(updated));
                  console.log('SAVED, now notifying');
notifySessionRenewed(req.app.get('io'), {
      client_id: client_id,
      lawyer_id: lawyer_id,
      requested_time: requested_time
    });
    
            //const updated = await concriege_list.findByData({ lawyer_id, client_id });

            return res.status(200).json({
                success: true,
                updated: true,
                data: updated
            });
        }


           if(!exist) user = await concriege_list.create(req.body);

       

       // const token = generateToken(user.id);

        res.status(201).json({
            success: true,
            
            user: {
                id: user.id,
                name: user.username,
                email: user.email
            }
        });
      //  console.log('concriege submited:', JSON.stringify(user));
    } catch (error) {
        console.error('Register error:', error);
        res.status(500).json({
            success: false,
            message: 'Server error during registration'
        });
    }
};

router.post('/concierge-requests', register);

router.post('/', concriege);
router.post('/concriege_data', concriege_data);


//router.get('/image/:filename', authController.viewImage);

module.exports = router;