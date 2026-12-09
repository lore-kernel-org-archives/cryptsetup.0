Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796822114;
	b=WSPrdosOjIZ7O//R4j0DSph2hv15AEDc8LufrUe27f7KW31r4VBrZqYVqfdoY20bTSeR
	 myFn5Xm/Q3l4RWjz+oZXj0LLog023PInizwLZklaoJACmtHn/Jnzoc17+mPKzwwhyrsKv
	 n9vwsPqApX41054/9YvtAG6XYVr6Qs5p2atUPWniz7c3XIfwNa3LaFcWquJhhrA7i3dqe
	 fRaVQBhU5JxWHyQyWXYq98XbHCPgTuXSC77H/+3qX6aGlXzb49GkIM8CGaAXufSg5Tukz
	 SCUMkF358Am+TRywKpMHQNDpbvwwaXbxDCbd5OJ2SzCMFz2ktp/KyFNFdHjDMibbs4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796822114;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=+FKl3DZZv6nHQf56QSXDAZBaz4GXvsgxHHwcnOCDHZY=;
	b=RCvYUctwAHoETfo5hBHnGpcl5OO81YcoaKUb7TiNTYYS5/TyDS7WJ2sjgxhzQPW2to1t
	 rVlDmc/HhQ8pquiq5OQli0suqOc7Zb6y3k7cHD3usW8hJJxVu0hxSL06NnAfIAfk8/Fro
	 6kHb766wgTu2xxFpvWhxZfrRPAXBejeeBHEEpPKgxeTTB12+YAwRiQydkap42SXinxB0A
	 bCMpC2Qra2dNqfQrSJ+E45HF9ZKoGLBSENxuGLp4FxGCcWbxnM+6vTF9eGrHHapSk2ozk
	 5Na9016Uy4Ou30E34Wu6aMOmYHw9Eh/bRYC3y6WqmE96fNuJGEYEcQjMubVyfqKI5ZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E59WqabE;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D032606A32F
	for <cryptsetup@lists.linux.dev>; Wed,  9 Dec 2026 13:15:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D032606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E59WqabE
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bc08ef4666so9687565e9.0
        for <cryptsetup@lists.linux.dev>; Wed, 09 Dec 2026 05:15:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796822112; x=1797426912; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+FKl3DZZv6nHQf56QSXDAZBaz4GXvsgxHHwcnOCDHZY=;
        b=E59WqabE6a2aTsm3fZXAae2Pt3MqbJfouA8EZIFMi3HXFQlRg7zGjAanL7r2MU1Zhf
         mu+MejJIWrCPTQ+TT3PvkZxX0ybLO6GH9m2pzpFbZJaMkUtsU7dVyg/NIdvhEyrC6eln
         iEf00xDTzNKXCfk4WcJvIW/wxshnbf/6jgxksagikjGOsnqMX0Ij0Io6M7EYxFV524vS
         hZlzQyIMyZmP14UFt7vGiSOSNtTLMl3ZhWTtxf/CB5ar8owr0X0qQs3NvjNuWqqHwgSe
         5fnqj5VGwhmj/5S0vhAfIW4g7zQbtjY7I+PCrsS0x9zatwV3nE8SKjCv/qrxaW0O3HNn
         COsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796822112; x=1797426912;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+FKl3DZZv6nHQf56QSXDAZBaz4GXvsgxHHwcnOCDHZY=;
        b=L1dVEB43zDGYdaPxogn4rk2OZENMIfp3pAB5QTsrGhgpPrVmruuTPcBqJhJEaPyERI
         V1it27yNY+Qcj9U1SsNKttF/4t6tf6WJKTWIWWmdpRuoVVgGO33xUVSI/+rjWgFiUgNW
         hH/4WOhJrMBQUnsvfN+EimNdLLXXhOnEC4gC5/jrwm3+fSn7fi1LKEWnepbqR3B1AynA
         ysmhdlby5lsawTnc/ikllM4HT2kzZeBCLLWzRela8pifwTzRUoF2b276Dfn9tJPDjQRX
         VY4Foo7UXHq8qtZFky9r0d9fDWBwXmiGOefCetqeeuMdI3LKdzfH/HEHsDuZ2C+P332j
         T20g==
X-Forwarded-Encrypted: i=1; AL+hErGM2/bqcVBLOitMftWrsSoUzB9fgQPpMwSaDbL3igiip7QDYTK04g2GD3oUIEUl+Wr+NF6xdSRbmGtr@lists.linux.dev
X-Gm-Message-State: APuU4Z8V77UTXxXtaqU1q9bYt3tKSh1mlgSOcZxvoA3egIiPVu7muCrJ
	PfVKCGNVhw76daFjUbYBWode7OlKavqDTw+OWyHCPvlAdacvP/JjuZ+A
X-Gm-Gg: AZFdTZcM+Ck3oJiK4dp1KQAEbWw56cO8e9KJ2e8puLDKqGi41NUyhclIAzywHI1hOOv
	qA99/nB5lvNHxrjkdo2T8V4e0DJmux4KvVIo3Y3kdJpf7t9rJIX7+BhxGU4bhXSR1GJ938ArSx4
	g7osOlO+sjsdjxPYwygfTwr63yV4yB+TJzbV+pP0XSz3p8yFcqv81o8JWKoe6wOdS1mUe4rn4rT
	1bPvFM6EC4vZ16S2HtsofO0ncL2X+ismV/b4mjtodd54FJ1Jw6NikvOKO2NiIQl7gB8KxW3Y1Rj
	OpxS+EKJt2by3avKnbilaWYRx0zeMTY9Ova8/t8UpLTe9dToKfKOO+FDMl/Yy57N2+Ur/unrJc4
	4Rx8v5D+YXM8I+FOwO5+iLDeEaP4n95BdkwwTJ2wET76Rk2P8de7H1WtdcmRUPd/XdSFi1N8xep
	TzJ75ZzOaVAvdLTxNmVs6iun38VWq98ZbDox5us6QzKbwDET58C2axTumL2o68T66CoPoX+W4h4
	lSYJS6UNsHRakidt7bdc4zPF14M1uWy28+K6RDecJhlzip07RrQRO8j5n9rg4J5V74g/B7mHHPB
	KFbrX+eljDkkGQlafpEGcgeN9OEcNsH8GUpGRpvNkxXLzhFU0CMwhcrasnIGep4FUPA/XiAfSA=
	=
X-Received: by 2002:a05:600c:4e15:b0:4bc:866:323 with SMTP id 5b1f17b1804b1-4bc0ed277c9mr48702265e9.11.1796822112309;
        Wed, 09 Dec 2026 05:15:12 -0800 (PST)
Received: from [192.168.2.14] (85-70-151-113.rcd.o2.cz. [85.70.151.113])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc0f1e9e8bsm37171895e9.4.2026.12.09.05.15.11
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 05:15:11 -0800 (PST)
Message-ID: <7e0a7665-b9a6-45e9-9621-e4be5a9f6a5e@gmail.com>
Date: Wed, 9 Dec 2026 14:15:11 +0100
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
Subject: Re: reencryption with multi keyslots in batch mode
To: Frederic Hoerni <frederic.hoerni@canonical.com>,
 cryptsetup@lists.linux.dev, Ondrej Kozina <okozina@redhat.com>
References: <ac44ad4e-e9ec-4ab4-ac8d-6b545ece7d2d@canonical.com>
 <b5e88240-b51b-4d6b-9eff-cda79448fc27@redhat.com>
 <5963a6a1-db5e-401b-a689-dae43ae78584@canonical.com>
Content-Language: en-US
From: Milan Broz <gmazyland@gmail.com>
In-Reply-To: <5963a6a1-db5e-401b-a689-dae43ae78584@canonical.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/3/26 4:07 PM, Frederic Hoerni wrote:
> I'm also thinking of another way to achieve the same feature with
> possibly less modifications and that would benefit to more than just
> re-encryption: add a kind of --key-encoding base64|hex option, where the
> keys are provided in base64 (or hex) and cryptsetup would unwrap them to
> the binary value. This would work well with newline-separated
> passphrases, which are already well supported.

https://bugs.launchpad.net/ubuntu/+source/cryptsetup/+bug/2191019

So you are already trying to patch Ubuntu, creating incompatibility with
upstream command line options. Could I ask why?

Thanks,
Milan

