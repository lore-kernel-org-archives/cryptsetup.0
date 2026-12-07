Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796639293;
	b=yZaTku6R2EEVru+HTTKPYGPtOquB6FwFbNx/zcvWxQ3zEM+74G+kJsiQqhWUWzeLU+EQ
	 XQu5Py/sC3ONOCYxg2JkB/5HIpind+BMRxOKiXvcRv8Ka8AdGYobpY1S/WH0exAt9zyal
	 jnwOB7aD1PRsvqs+0eYv9YHvQC0WXT9qzNBNyL3Dj0Wf9XYaXS+d5BnX77MGrsMf5U7yf
	 GXJLC7hNIAEACCKt76mHRQmx3UtAgmN8di1fRlesvYobEvm3uob95PL/41plXxxUEtiRD
	 ROOlMOBudQBBAdrstFTJQOMf5c4ZQvpPIq4+4zcfMzV70NjcW/xq2naOWl72Tc9id3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796639293;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=iogES8wKuL8aGnMDFkjdmG+N5pqJDu49DzUtzvrGias=;
	b=Z7UxWSApu3Iflu9ZL28J4QqRKENlFwusCTS+qJQlqBAsXIbtaTARhafBRnQErmds61v8
	 taSbwd0IzmheAYejxlc9eXnbjKb2dD7Ochk/EUu+yCWuhn1K8/BKjdfPeVqHxeJqE1Dal
	 6Ko2AmeVLu4Bqqcss2bjJELhP+FNcbP7qedhe0iwFj/isCeBiG05abQesAvsgjYyhV785
	 ig82WSx8/dz+ejEg/qJ86EmcBjKhaAenBivZWVAtGBnQZDb8CysIbEwb8miIPXoael2Q8
	 zLc0mNMCBPqyU9mkePW+l6v78omfLTrrKYu2Yivj+4P20ytuX9Ctn0VV4vaPNVUfqSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PYKF2vOV;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BD97606A31F
	for <cryptsetup@lists.linux.dev>; Mon,  7 Dec 2026 10:28:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BD97606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PYKF2vOV
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4c84abcb549so2563221f8f.1
        for <cryptsetup@lists.linux.dev>; Mon, 07 Dec 2026 02:28:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796639291; x=1797244091; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=iogES8wKuL8aGnMDFkjdmG+N5pqJDu49DzUtzvrGias=;
        b=PYKF2vOVV36YVh/9oULSJkUKuOncjsKQO+l8wqI5P4wX9MbDMse73K9rcU8ncC1H1f
         Nf0ExDjCd/rnFVdlyZaJezv3Ww/EYe5MSXeEdRKWBa+e0/WV4RObMI8wmIYiDPewoifP
         +ARqG0Zd+SXIqig2rbIqXEnl+aeB7rpECwFOIZEWedI/Z/oTFFam948rMw9op8oNZGn8
         iw2Uc9oaI9MQJXMh8FF3IkvFYRLDcRm9OY55vNc3AbS7J7q4kvPWejlkh72vORpXkEuv
         9jI2g+oYfbOrlm4Q1HGBTvqY2BivtVPeA/MK4OfILf66ZbTNNjnlcLqduY8l+fUE2qlY
         JU2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796639291; x=1797244091;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iogES8wKuL8aGnMDFkjdmG+N5pqJDu49DzUtzvrGias=;
        b=N94fx8cudYvQjnVmGyBa7RJbl1cowF8YnvtcmBr66n6LqcaOqMajnERobz2iB7DHNO
         uwe9WYJw7GwuJTWl2680h1MCmjy0DzDIE3n2ywYOl4fX9/Xb1RyAK/6WG56xesKJtHsK
         Ul744Yvw4YlZv1LmcOBM6Fy1Q9x5dgxXQqP+q+/XfvkCPo64FYSXbhVK2bj0CnDXP9DP
         PIrsi7RkkuZQ/iC3MO45+x3AuLyuecVUY4fPGrMPZCnbnRTYtmaFRv4jEjjYXiS+uk+Z
         14EZJ9IYo19zXxsNPuFnyVgsZLum1D+SEgIsrapoS9oPIYbuEwUAxi3LXuzpL67JPsme
         d2lg==
X-Forwarded-Encrypted: i=1; AL+hErEwCUXEJyOTPTAOzYkI2FUNHpGryI3EyDrblFnZ/7Eg2FpoYevcp7VVU4o9pKq5FOfspYfCGYHpggY2@lists.linux.dev
X-Gm-Message-State: AB4q+uFRcZ0cTl3Izhu9YC7am7m1dJ4hzcXEF50hF2T+zowmQtKz1knU
	rcXQDckKm2Rd//OUzmz8yCpj3FAPbekniP6Xt8oKPycuSxMS9u0RYh2o8B6lIg==
X-Gm-Gg: AZFdTZcyy2ffRcmDjv4FypsVtexlXBy+D/iuBx1ok7WxTrWE1SBVRAM+dIMTRJtHZaa
	EkPjr139HllqzRnu1cvMu69YwfvApDDljRqylz2JjY9Gs/yDhuRGoVoeOIae/ft7GwzNxcU1KsK
	pgHZhN4cH8Kaz+4Lyj/dMDvkXDAXNtAWuFf46nGXOFXwwQXlR8nGLpDK0rJSF/o9+FWpFupzL7P
	jQ7MfaUXq8jC85EXBVs3NBr0/NZDlNZO8LnarFsu2kGmNtbVsxzufe2SVrZ731dJoaSLEkvp7Wn
	fcJe+Z5auZzw4Yy+j+maeGYZ61cXnFezQtoyMmf/jx5pFHKOeG7Sf9hoRpoPc5X4BYPquXk87Fl
	VbG5uT+OFMBGQ3f9fYy2eFiqDFEtei9JCdKB8tdGGfSv9b3nQNuWIGr7ST0jA7d801bIWkTAzPl
	SYY6xytGv66GY8Sz6/uOr/FYjEHENPer1VlVaj3D+iZBiHLlva5UvAkGfWxYOEx4M3Wull0PAVC
	2zIr+yqyHfOQmMRcUoJ/aSAdwYMR2jbFW4uMddJXKzO4C8kLstcmXG9Y6n+17+A6Mz5sU/Aj7XY
	8AyAEXAFBHO1JWRwkGOqfu9uTEsqxBbi4PKBu1z+VJKfTtYLpxHp
X-Received: by 2002:adf:e194:0:b0:48e:2108:4d28 with SMTP id ffacd0b85a97d-4d1e89e5948mr18396887f8f.13.1796639290662;
        Mon, 07 Dec 2026 02:28:10 -0800 (PST)
Received: from [192.168.2.14] (85-70-151-113.rcd.o2.cz. [85.70.151.113])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ad151sm22823315f8f.15.2026.12.07.02.28.10
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 02:28:10 -0800 (PST)
Message-ID: <5af6c832-917a-466f-ba5f-4dffd7b0036d@gmail.com>
Date: Mon, 7 Dec 2026 11:28:09 +0100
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
Subject: Re: cryptsetup 2.8.9
To: Christoph Anton Mitterer <calestyo@scientia.org>,
 cryptsetup development <cryptsetup@lists.linux.dev>
References: <e920e6b4-c1a0-4e38-8099-739d6dcd1621@gmail.com>
 <9bdaa2de95cd36bf0203d812273b5f9f1ecd47eb.camel@scientia.org>
Content-Language: en-US
From: Milan Broz <gmazyland@gmail.com>
In-Reply-To: <9bdaa2de95cd36bf0203d812273b5f9f1ecd47eb.camel@scientia.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Hi,

On 12/1/26 11:46 PM, Christoph Anton Mitterer wrote:
> With in particular that OPAL attack now being known but 2.8.9 still
> defaulting to not enforcing the hash requirement... doesn't that
> effectively widely open the gates for that very attack for all
> scenarios where an attacker has somehow access to the underlying
> device?

Write access is not enough, in addition to modifying metadata,
you need to emulate SED ioctls (including emulating OPAL Discovery0 reply
to enable it etc). Or patch a disk firmware to store received data.

It is a nasty bug/mistake, but I do not think it affects common scenarios much.

> I mean this sounds as if might effectively break the security model of
> quite a few people who do FDE?
> 
> If an attacker has physical access, couldn't he just forget the meta-
> data so that cryptsetup think it’s an OPAL device sends the key and
> that is intercepted on the physical level?

Yes, but in the common scenario it means physical access, or backdoored
kernel. In both situations you have other issues already.

The problem is with "cloud" systems, where you do not trust hypervisor.
FDE was never designed for this use case, we made it only worse here...

> Regarding all the other issues… it’s a bit difficult for end users to
> actually asses their impact, so could you give some guidance one what
> one should do now?

Upgrade. And be prepared to do it again.
This is not the last release fixing bugs found by AI models.

We asked Red Hat security team to assess some issues and assign CVEs,
but as everyone is saturated with security reports, it will take time.

I am not fan of holding fixes in embargo for a long time (with the exception
of very serious issues where it needs coordination).
So we tried to do our best here. With extremely limited resources we have.

I tried to explain issues in my own words in Release Notes, rephrasing
long (and scary) AI descriptions. But you can see original reports,
(without reproducers) and assess them yourself.

...

> Should one perform any steps now? Like re-encrypting with fresh keys?
> Or manually wiping some areas? Or anything else?

If you use SED OPAL, update metadata with repair command.
And obviously upgrade to recent stable release.
I do not think there is need to do anything else, in general.

> Speaking of wiping… it was mentioned several times that now things are
> wiped, but especially on flash drives, isn’t wiping anyway mostly
> futile?

It depends. I think AF split still helps here.
Discard should work too, just it could take some time.
Some research study would be nice, but nobody will pay for it.

> Last but not least… I was merely wondering, don't all the meta-data
> related issues indicate that, cryptsetup should rather never use any
> non-signed meta-data at all?

Yes. It would need new version of LUKS metadata.
I hope one day we can do it.

Milan

