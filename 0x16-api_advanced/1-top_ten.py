#!/usr/bin/python3
'''
    This module contains the function top_ten.
'''
import requests
from sys import argv


def top_ten(subreddit):
    '''
        Queries the Reddit API and prints the titles of the first 10 hot posts
        listed for a given subreddit. If not a valid subreddit, prints None.
    '''
    user = {'User-Agent': 'Python/requests:top_ten:v1.0 (by /u/yourusername)'}
    url = 'https://www.reddit.com/r/{}/hot/.json?limit=10'.format(subreddit)
    
    try:
        response = requests.get(url, headers=user, allow_redirects=False)
        if response.status_code != 200:
            print(None)
            return
        
        data = response.json()
        posts = data.get('data', {}).get('children', [])
        
        if not posts:
            print(None)
            return
        
        for post in posts:
            print(post['data']['title'])
    except Exception:
        print(None)



if __name__ == "__main__":
    top_ten(argv[1])
