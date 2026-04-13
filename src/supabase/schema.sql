CREATE TABLE IF NOT EXISTS verses (
id  INT PRIMARY KEY GENERATED ALWAYS AS IDENTITY,
reference text,
text TEXT, 
theme_id INT REFERENCES themes(id)
);

INSERT INTO verses (reference, text, theme_id) VALUES
('Romans 12:2', 'Do not conform to the pattern of this world, but be transformed by the renewing of your mind.', 7),
('Proverbs 3:5-6', 'Trust in the Lord with all your heart and lean not on your own understanding; in all your ways submit to him, and he will make your paths straight.', 4),
('Isaiah 40:31', 'But those who hope in the Lord will renew their strength. They will soar on wings like eagles; they will run and not grow weary, they will walk and not be faint.', 12),
('Mark 5:36', 'Do not be afraid; just believe.', 1),
('1 Peter 4:8', 'Above all, love each other deeply, because love covers over a multitude of sins.', 3),
('John 3:16', 'For God so loved the world that he gave his one and only Son, that whoever believes in him shall not perish but have eternal life.', 3),
('John 14:6', 'I am the way and the truth and the life. No one comes to the Father except through me.', 6),
('Matthew 7:12', 'So in everything, do to others what you would have them do to you.', 3),
('1 Corinthians 13:7', 'Love bears all things, believes all things, hopes all things, endures all things.', 9),
('Galatians 6:9', 'Let us not become weary in doing good, for at the proper time we will reap a harvest if we do not give up.',1),
('Romans 12:21', 'Do not be overcome by evil, but overcome evil with good.', 8);



CREATE TABLE IF NOT EXISTS themes (
id  INT PRIMARY KEY GENERATED ALWAYS AS IDENTITY,
name text
);

INSERT INTO themes (name) VALUES ('Faith'), ('Hope'), ('Love'), ('Trust'), ('Perseverance'), ('Truth'), ('Guidance'), ('Justice'), ('Patience'), ('Grace'), ('Wisdom'), ('Strenght');
