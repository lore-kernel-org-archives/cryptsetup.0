Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796032650;
	b=w0AK2echi1cYkWMvRCsnzfIy2jViEvEWSsOvwxHQeRtd7ptILjfEZ9Jv/e80GeqArvnJ
	 TCDDOc4er3JJ0PQnysz427BEQesUXsM/x1ZsXDfYiod+jM/zo0zrTnI/KxhJKo+LwdCCp
	 x1P66Qsj1/q410Q57ZyCYc/p+acv+w8f/g/XbpCGThEG+DtGp2O0xCbK6FTEKUcWPzXxW
	 kQeRAPcRRKIhWRH/pqIhaleYz8BLHc3ORFn79NIIyFhwZW8cTek4WW/YXtfeXKVNJaLKp
	 AscEi9HNWMt/yqbgb7uXX5nTLC42mGNF19r30FALPkcxr6VYc8NJKpV0Q6MRXSErz/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796032650;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Language:Content-Type:
	 Content-Transfer-Encoding;
	bh=sHNB9oiZr8lmStddVTcjRBT4NMP7rXESjvlq+gAN+i0=;
	b=Br1IiXyKZ7KPWKl+1towYZ6KStMudGtgCY5ek32UFw+2xH/3dbjCcaK13uEhioLztWis
	 /isHWQfYOZTZRCZoul1FVZ/JCDatDdI9DJ73Y7BfaHh3F5Ygp3b3D6m4vh8g6GrqQEmzP
	 Kmqg236CDOLi9LNd4uLhbaLmIey0bnp/9zKAZARoxpacpTk3D9PmrN9pfo8EFzMw8cgO1
	 7FTLM3ueRYVTQ2ecDsvgSyiHQYDyP7mZMtxrTxIJOhgcwxl/Mh8y6IMMWy6Jj5BQyLuc8
	 2ITHAbIcw2tSd5R3yZ4Wv72uiW1pKzwv7rgeA/Hp1MHwVS5h7kLQEjvTRvIV+lUmgDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=V9uhKXhX;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5B23606A320
	for <cryptsetup@lists.linux.dev>; Mon, 30 Nov 2026 09:57:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5B23606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=V9uhKXhX
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796032648;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=sHNB9oiZr8lmStddVTcjRBT4NMP7rXESjvlq+gAN+i0=;
	b=V9uhKXhXzU3SF1QHXJ+zBXAmkFJl1GlWi7e2Ci40vquAkC8dgSJOq3nBWrFNSUabtpYEQm
	TNHHextW/qxJiAAeULnXIE/1DKc1YHca6/KtcXJo/UoH11Jn8/uYtkrL7GnfTggxsUrV1r
	q54OawrQ5lYvdhc1lA4U31K+C5KLM7U=
X-MC-Rep: binary re single
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com
 [209.85.221.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-147-7_luA0sCMm-ca3zvomqEFg-1; Mon, 30 Nov 2026 09:57:26 +0000
X-MC-Unique: 7_luA0sCMm-ca3zvomqEFg-1
X-Mimecast-MFC-AGG-ID: 7_luA0sCMm-ca3zvomqEFg_1796032646
Received: by mail-wr1-f72.google.com with SMTP id ffacd0b85a97d-48e0389d6f9so2113322f8f.1
        for <cryptsetup@lists.linux.dev>; Mon, 30 Nov 2026 01:57:26 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796032645; x=1796637445;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sHNB9oiZr8lmStddVTcjRBT4NMP7rXESjvlq+gAN+i0=;
        b=OAgXhVazmUr61y1uWg+5TjPN4jbddcQdRtwVfqv6hQu7K4T6MYdIzB4v8UHzd7CIzh
         7/XhT1ETZwRRD3TCWk+bo+KiBkOCYKJiNta3C/USqeF6rCP5tejfK5iHkUnSH4XxD+b2
         uBBuHaBDZq8YiwQ3QENmd3YEqJ6onhvladZYLwCd0IiI/Tf47NYI7s7cTPAauuvbUrm3
         fn4gqoxWFbjOs//DrY6Jt1cyPT8MI+AnBAH6HNkiU9TPRp790aD/0XHiid/jVBAxiUJg
         OAB2T/qGMPqsa+6pHepJO4OElJs/r29jzOH81BuwZUizyuAmeEj/z5Cl8nJzLHS0umb9
         zgew==
X-Gm-Message-State: APuU4Z/pYkbMMX/f4LaFyLiGZxXYZapk4NWJYzL8BRSTUAO/bPjghu5J
	Niw4ZAw4UOb0XEfwdLmKRx8YgsSQmLklxLTg42tdRgMoUBspMqr9UY86bpVTnTSm6xDGeDqrtw/
	MZHJtupsx5bjKHweEO+TF85itNRjTVRzozVzois6LrQRCd8SOcSkzfzJJ1H6WJPl8uGPwiHOWl3
	8LkHGqdYz0bgKPzQm2NLvIwt2OTW0y5PTWUr5esCcxE0CA
X-Gm-Gg: AZFdTZcH2HbCYz4TL3fZuaUeLfL2lIkif4b77K6ZcOYgMasTZCJbmYac6kPKiLeSm8i
	FbtXmaYKjDb11lv3GxYsfE0Q/uehCkdP/HtJC2BbwQIugi2GvZpMLSyLHg1lTRCF4v5zGUrck2T
	ZiByQPw8uZARGR0qAGF3qW/DUGR1OxlDQVP4LIYVMpXLVIsGYeYaWvoOtOHuPzQCPj7EklDJkt2
	84WncuxesDfIcsvL+loEjDqh20lKFaf+zPdbbO+uq8c9bxijufb0WAoB1fRU8glaQYGUGniZeIl
	lyZHGwbArf4a5YspoBSXq9kId4FvzshG/mNxBU44JsVINGwy/pGU7NLlGtjizDuXcsNd8ScLNBi
	8b4QWYndbKwWGK17p97F/LcNqrKsIZcSlu/ZIn+k+g+t+y+bxfv4=
X-Received: by 2002:a05:6000:4812:b0:491:a219:8506 with SMTP id ffacd0b85a97d-4abb55183dbmr62671355f8f.48.1796032645591;
        Mon, 30 Nov 2026 01:57:25 -0800 (PST)
X-Received: by 2002:a05:6000:4812:b0:491:a219:8506 with SMTP id ffacd0b85a97d-4abb55183dbmr62671312f8f.48.1796032645147;
        Mon, 30 Nov 2026 01:57:25 -0800 (PST)
Received: from [10.202.150.114] ([213.175.37.14])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6baa397asm64252910f8f.48.2026.11.30.01.57.24
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 01:57:24 -0800 (PST)
Message-ID: <4596c59c-1735-422c-9802-3fb6daee6a35@redhat.com>
Date: Mon, 30 Nov 2026 10:57:24 +0100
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
Subject: Re: Rotating OPAL range key
To: cryptsetup@lists.linux.dev
Cc: xeyrion@gmail.com
References: <CAB9Cg3=1UKw0KHYDh42P69wPDm1DABfLNDsftjdTJp6s6YvE2A@mail.gmail.com>
 <e9143d96-db6f-46dd-8804-10254d859864@redhat.com>
 <CAB9Cg3mL=UTS2zgvi3LNC9BmbJLp=6ALrK79YADpDEd1Rv4DVQ@mail.gmail.com>
From: Ondrej Kozina <okozina@redhat.com>
In-Reply-To: <CAB9Cg3mL=UTS2zgvi3LNC9BmbJLp=6ALrK79YADpDEd1Rv4DVQ@mail.gmail.com>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: 6XUcrdJMEqPIIRH2HMgWCSXDc0mbGWaJ8kgEDgjFVwE_1796032646
X-Mimecast-Originator: redhat.com
Content-Language: en-US
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 11/15/26 04:36, xeyrion@gmail.com wrote:
> 
> What makes it less useful without SUM? Does it not address the exact
> use case of rotating a compromised LUKS key and the corresponding
> OPAL2 user pin?

Devices not configured for SUM (Single User Mode), or devices without 
proper support for it, can not effectively cut off access to the locking 
range protected data by changing a PIN of User authority associated with 
the range. The Admin1 PIN has always full access and can unlock the 
locking range. This is mistake in OPAL2 standard fix by SUM extension.

SUM fixes this problem by not allowing Admin1 PIN to be used to unlock a 
locking range configured for SUM. Admin authority can only erase such LR 
but it does not get access to the data.

O.
