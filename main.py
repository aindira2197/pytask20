import argparse
import os
import sys

def create_parser():
    parser = argparse.ArgumentParser(description='CLI tool')
    parser.add_argument('-n', '--name', type=str, help='Isminiz')
    parser.add_argument('-f', '--file', type=str, help='Fayl nomi')
    parser.add_argument('-d', '--directory', type=str, help='Papka nomi')
    parser.add_argument('-c', '--create', action='store_true', help='Fayl yaratish')
    parser.add_argument('-r', '--read', action='store_true', help='Faylni oqish')
    parser.add_argument('-w', '--write', action='store_true', help='Faylga yozish')
    parser.add_argument('-p', '--password', type=str, help='Parol')
    parser.add_argument('-s', '--size', type=int, help='Fayl hajmi')
    return parser

def create_file(file_name):
    with open(file_name, 'w') as f:
        pass

def read_file(file_name):
    with open(file_name, 'r') as f:
        content = f.read()
    return content

def write_file(file_name, content):
    with open(file_name, 'w') as f:
        f.write(content)

def main():
    parser = create_parser()
    args = parser.parse_args()
    if args.create:
        create_file(args.file)
    if args.read:
        print(read_file(args.file))
    if args.write:
        write_file(args.file, args.name)
    if args.directory:
        os.mkdir(args.directory)
    if args.size:
        print(os.path.getsize(args.file))
    if args.password:
        print(f'Parol: {args.password}')

if __name__ == '__main__':
    main()