Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.254.200.128
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798185328;
	b=VY4hWcRkZpfw1mIohn43fRk0ObEfbdze3PO/2QMqJ1m3G+cpWM8kL7OB/b10hblE/lM8
	 HKUwsbuXdMUs9S+GXQ12/xCC3ET1P0jbY38r2UcuU6mmLi9JVTbLgtCMsA5Ef7dqc7S8A
	 U2yACy9v8BRehB93hVIbkgTTwcnupIFYY33o/S3ixYEhhRHAj1ovxsUzg6tVR30WirVOV
	 nyc0712jPbjWHyY22T5q9iPvRNQE7b1kbCYn9gYU7hzaqLgMDfAILyZGRghj1tF1xh/NR
	 BiqPjA7f0OZJlqBDngP+0rxbn/+t/vn/msPtm57BerPYKaBZTgYo6RD5cqGDGTF6raw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798185328;
	h=DMARC-Filter:DKIM-Signature:X-QQ-mid:X-QQ-Originating-IP:Received:
	 X-QQ-SSF:X-QQ-GoodBg:X-BIZMAIL-ID:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:
	 X-QQ-XMRINFO:X-QQ-RECHKSPAM;
	bh=NkpWLsiGWlfLjsXbmBGnkJbF1kb1Y5rCQbw0TZ9wPTc=;
	b=itmA04SB6xqNoMDoC/gjbPoZItEITlYPwXvb2UqycwoNGpkFTLp9w0qfqmR9WLgkXKiG
	 eKMGUHMTc8vvqyVh/Dcar32Lsk7qnTkbojYh0D4Ua/WMQdG3An6rPsArfRnQQdLQ/dLIZ
	 WgBc5Jugm5Aim7DRiXDE78T7KkmynyqQGzm842xEK9rof7r1Ax2CjNixMmvq/cK5PeRol
	 CbazfDTySs659eNSFAMn8HmvNiWn3ua6Yk0vuWQWnylWBtedXORGxkchhRH/GX4POLiOc
	 Ucs2xlYpE7bU6W12/0mICtNrrrdE4l/KbhLrWxYSXnKWgFipIQysSFidhGM4khrGCxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=uniontech.com;
	spf=pass smtp.mailfrom=uniontech.com;
	dkim=pass header.d=uniontech.com header.i=@uniontech.com header.a=rsa-sha256 header.s=onoh2408 header.b="dkd4u/9v";
	arc=none smtp.remote-ip=54.254.200.128
Received: from smtpbgsg2.qq.com (smtpbgsg2.qq.com [54.254.200.128])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CD4F606A31A
	for <cryptsetup@lists.linux.dev>; Fri, 25 Dec 2026 07:55:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0CD4F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=uniontech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=uniontech.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=uniontech.com header.i=@uniontech.com header.a=rsa-sha256 header.s=onoh2408 header.b=dkd4u/9v
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=uniontech.com;
	s=onoh2408; t=1798185317;
	bh=NkpWLsiGWlfLjsXbmBGnkJbF1kb1Y5rCQbw0TZ9wPTc=;
	h=Message-ID:Date:MIME-Version:Subject:To:From;
	b=dkd4u/9vXcuS7i5AohUaXq8j9muLXt40/FI5bFze1Bcb10lPws2lvIvCQ58q/hp1U
	 iYD+2wAA5eRayYgrNaDwtt7zjPew3wwFAncGdkroGdWJva4iBKRtv+66tA8s4kWZHH
	 hq2s9R83cc2yU8C52eu4jk0wL46hB2ZCNHQLnnvo=
X-QQ-mid: esmtpgz14t1798185315t15d24043
X-QQ-Originating-IP: /HFu3tOWQ4WjIGgJeWrlW2JLvIixlJDY1Sv84n6LEls=
Received: from [10.20.50.84] ( [113.57.152.160])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Fri, 25 Dec 2026 15:55:14 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 6834443342080252801
Message-ID: <90FD21731FBD1573+b85c0132-ac25-4619-94f1-124fdb58d168@uniontech.com>
Date: Fri, 25 Dec 2026 15:55:14 +0800
X-Mailing-List: cryptsetup@lists.linux.dev
List-Id: <cryptsetup.lists.linux.dev>
List-Post: <mailto:cryptsetup@lists.linux.dev>
List-Help: <mailto:cryptsetup+help@lists.linux.dev>
List-Subscribe: <mailto:cryptsetup+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:cryptsetup+unsubscribe@lists.linux.dev>
List-Owner: <mailto:cryptsetup+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] reencrypt: Do not run PBKDF benchmark for LUKS2 init on
 certain conditions.
To: Milan Broz <gmazyland@gmail.com>, cryptsetup@lists.linux.dev
References: <58F55A37508E1A9F+20261223093820.338543-1-liangbo@uniontech.com>
 <87a89242-d41b-412b-8255-0d6962331e3b@gmail.com>
From: Liang Bo <liangbo@uniontech.com>
In-Reply-To: <87a89242-d41b-412b-8255-0d6962331e3b@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-QQ-SENDSIZE: 520
Feedback-ID: esmtpgz:uniontech.com:qybglogicsvrgz:qybglogicsvrgz5b-0
X-QQ-XMAILINFO: OKhYnE1LzMsBC+dNWWhh2XjUcBHjyW7BajF+4dVFNM3TXT/H+AzjH+To
	FTG6CWgwXvBwRHKWftuRlC5immgkJnpIGt56fCN0X7CTVCVLK5sigDdaMMHAI8MFg3k7yLD
	QEQO0TN9RfwHs9oOqIMHqeMQhttlaOvousXcRK4qY6Lf/INXg5IjJcABJHznV+pc6Z+ZjLo
	l39Lu4WXGta3POmX6E1L7Mz9uyqkH2Jgckr1GkfYCsORJ/4pGrC2JI9jWuMO7MueNB2aX/9
	KJOQdJYDareBUsmnEzdnP1teT3SFwOHCslG7sSv1HP1lofMVtSAK3HOxf4Ki/pVnxY0flJX
	8C6d6WFKnK2wJiMa529xuDN6E96R7iLPXNKQSOxZNqmeRMnis96b/iXFQgdPaK5MliiHwQL
	YhQbXNW4RKDP5VjIRggFlLNV1gPqwKPym4XgzXXfhu8FydWiQsYppZHrSWPMZ7MWcwsCtJ9
	mItRRucph64kQNBNx/TxnoSIro/gXsQ+f/NNWxA8hxhw81wnSNLAUpeZ96FCoDsb8GmjCc9
	RlTj/yPxDAD/+/7/COHoLStUT7Dj3QslTCdQ2DbiDApCAjD/qUoD39HBmOcU9NoaivXZGK4
	eLOLjWXngP8H0wBPil8V+XUqcgEElatMS+Kc5ZeSqT45g2NMRlb7IYMtIMQKntvjfHehcUo
	x5+kQ8Me1FaREnAIiFB4lVFTvKejn9LeWlWgSDxr1H9nLHt0kotGfAHFPQ8GaC5piQDAesw
	S3pVGvOkcdw9khnY9kL69aSLfTkHqpnQOFIKemPvgAgZPAoV3Ukgcs+6SRhXcHQANrCeNFL
	TdVehDMN5mmYS1/Jr4L1ooFvpnd9jqVWwS1KdjE4/clP3CpcmEObwlaH/ILLYXENPOaLZ/x
	KvEDGrL1KUaU5avHM0kF1IwePf5F2q0g44W/aM9uRhOFrf8uRMhDXPHbt+AivD8KksPAGRM
	KHE2YdaHaEeWB9jisD38Ry/0wa9dgRJlTilmm0rQVIUVaYGBmqIUfBpkHB7Yta0TYjQdUtO
	OfWLQ36fzUeKvVkZ0/7L8R9FQXLxE=
X-QQ-XMRINFO: Mp0Kj//9VHAxzExpfF+O8yhSrljjwrznVg==
X-QQ-RECHKSPAM: 0

Hi Milan,

I create the MR 
https://gitlab.com/cryptsetup/cryptsetup/-/merge_requests/1076.

Thank you for the suggestion!
Liang Bo

On 12/23/26 18:12, Milan Broz wrote:
> Hi,
> 
> thanks for the patch, but please create merge request in project as this 
> is not a trivial contribution.
> https://gitlab.com/cryptsetup/cryptsetup/-/merge_requests/new
> 
> There are some recent changes on main, so it is important you base it on 
> the last main branch commit.
> 
> Thanks,
> Milan
> 
> On 12/23/26 10:38 AM, Liang Bo wrote:
>> Call set_digest_pbkdf_params() before 
>> crypt_reencrypt_init_by_keyslot_context() in the encrypt and LUKS2 
>> reencrypt initialization paths. The verification digest then reuses 
>> the keyslot PBKDF parameters with CRYPT_PBKDF_NO_BENCHMARK unless 
>> explicit PBKDF options are provided, avoiding an unnecessary benchmark 
>> during header initialization.
>>
>> Assisted-by: Codex:deepseek-v4.1-flash
>> ---
>>   src/utils_reencrypt.c | 8 ++++++++
>>   1 file changed, 8 insertions(+)
>>
>> diff --git a/src/utils_reencrypt.c b/src/utils_reencrypt.c
>> index f423e428..53f72425 100644
>> --- a/src/utils_reencrypt.c
>> +++ b/src/utils_reencrypt.c
>> @@ -815,6 +815,10 @@ static int encrypt_luks2_init(struct crypt_device 
>> **cd, const char *data_device,
>>           params.data_shift = imaxabs(data_shift) / SECTOR_SIZE,
>>           params.resilience = "datashift";
>>       }
>> +    r = set_digest_pbkdf_params(*cd);
>> +    if (r < 0)
>> +        goto out;
>> +
>>       keyslot = !ARG_SET(OPT_KEY_SLOT_ID) ? 0 : 
>> ARG_INT32(OPT_KEY_SLOT_ID);
>>       r = crypt_reencrypt_init_by_keyslot_context(*cd, NULL, NULL, kc,
>>                               CRYPT_ANY_SLOT, keyslot,
>> @@ -2137,6 +2141,10 @@ static int reencrypt_luks2_init(struct 
>> crypt_device *cd, const char *data_device
>>           r = reencrypt_add_new_keyslots(cd, prefer_token, &kcs);
>>           if (r < 0)
>>               goto out;
>> +    } else {
>> +        r = set_digest_pbkdf_params(cd);
>> +        if (r < 0)
>> +            goto out;
>>       }
>>       /*
> 
> 

