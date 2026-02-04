import 'package:flutter/material.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text('Profile'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(vertical: 20),
        child: Column(
          children: [
            Center(
              child: const ProfilePic()
            ),
            SizedBox(height: 20,),
            SignIn(),
            SizedBox(height: 20,),
            ProfileMenu(
              text: 'My Account',
              icon: Icon(Icons.person_2_outlined),
            ),      
            ProfileMenu(
              text: 'Settings',
              icon: Icon(Icons.settings_outlined),
            ),
            ProfileMenu(
              text: 'Reports',
              icon: Icon(Icons.report_outlined),
            ),
            ProfileMenu(
              text: 'Help',
              icon: Icon(Icons.question_answer_outlined),
            ),                  
          ],
        ),
      )
    );
  }
}

class ProfilePic extends StatelessWidget {
  const ProfilePic({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 115,
      width: 115,
      child: CircleAvatar(
        backgroundColor: Colors.grey,
      ),
    );
  }
}

class ProfileMenu extends StatelessWidget {
  const ProfileMenu({super.key, required this.text, required this.icon});
  
  final String text;
  final Icon icon;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      child: TextButton(
        style: TextButton.styleFrom(
          padding: const EdgeInsets.all(20),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
          backgroundColor: const Color.fromARGB(255, 236, 236, 236),
        ),
        onPressed: () {},
        child: Row(
          children: [
            icon,
            SizedBox(width: 20,),
            Text(text)
          ],
        )
      ),
    );
  }
}


class SignIn extends StatelessWidget {
  const SignIn({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text('You are currently not signed in',
          style: TextStyle(
            fontSize: 17
          ),
        ),
        SizedBox(height: 8,),
        ElevatedButton(
          onPressed: () {
            Navigator.push(
              context, MaterialPageRoute(
                builder: (context) => SignInPage()
              )
            );
          }, 
          child: Text('Sign In')
        ),
        SizedBox(height: 8,),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Don\'t have an account? ',
              style: TextStyle(
                fontSize: 15
              ),
            ),
            TextButton(
              onPressed: () {
                Navigator.push(
                  context, MaterialPageRoute(
                    builder: (context) => RegisterPage()
                  )
                );
              },
              child: Text(
                'Register here',
                style: TextStyle(
                  fontSize: 15,
                  decoration: TextDecoration.underline,
                  color: Colors.blue
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class SignInPage extends StatelessWidget {
  const SignInPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Sign In'),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: Container(
            height: 400,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              color: const Color.fromARGB(255, 228, 228, 228)
            ),
            child: Padding(
              padding: const EdgeInsets.all(10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 20,),
                  const Text(
                    'Username or email',
                    style: TextStyle(
                      fontSize: 17
                    ),
                  ),
                  TextField(
                    decoration: InputDecoration(
                      border: OutlineInputBorder(),
                    ),
                  ),
                  SizedBox(height: 20,),
                  const Text(
                    'Password',
                    style: TextStyle(
                      fontSize: 17
                    ),
                  ),
                  TextField(
                    obscureText: true,
                    obscuringCharacter: '•',
                    decoration: InputDecoration(
                      border: OutlineInputBorder(),
                    ),
                  ),
                  SizedBox(height: 50,),
                  Center(
                    child: ElevatedButton(
                      onPressed: () {}, 
                      child: const Text('Sign In')
                    ),
                  )
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class RegisterPage extends StatelessWidget {
  const RegisterPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Registration Page'),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: Container(
            height: 500,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              color: const Color.fromARGB(255, 228, 228, 228)
            ),
            child: Padding(
              padding: const EdgeInsets.all(10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 20,),
                  const Text(
                    'Email Address',
                    style: TextStyle(
                      fontSize: 17
                    ),
                  ),
                  TextField(
                    decoration: InputDecoration(
                      border: OutlineInputBorder(),
                    ),
                  ),
                  SizedBox(height: 20,),
                  const Text(
                    'username',
                    style: TextStyle(
                      fontSize: 17
                    ),
                  ),
                  TextField(
                    decoration: InputDecoration(
                      border: OutlineInputBorder(),
                    ),
                  ),
                  SizedBox(height: 20,),
                  const Text(
                    'Password',
                    style: TextStyle(
                      fontSize: 17
                    ),
                  ),
                  TextField(
                    obscureText: true,
                    obscuringCharacter: '•',
                    decoration: InputDecoration(
                      border: OutlineInputBorder(),
                    ),
                  ),
                  SizedBox(height: 50,),
                  Center(
                    child: ElevatedButton(
                      onPressed: () {}, 
                      child: const Text('Register')
                    ),
                  )
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
