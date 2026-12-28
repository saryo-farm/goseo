import pefile,sys
pe=pefile.PE(sys.argv[1]); pe.OPTIONAL_HEADER.DllCharacteristics=0x8540
pe.OPTIONAL_HEADER.CheckSum=pe.generate_checksum(); pe.write(sys.argv[1]+'.tmp'); pe.close()
import os; os.replace(sys.argv[1]+'.tmp',sys.argv[1]); print('pefix ok')
