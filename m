Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797616735;
	b=gVqhp80xh0KByMHHhLu9X8VuELEt0C6+LeYWTGzoN5CCjx6F3KoQIYygQ5geINjFD+1O
	 tPIi0pmuDxqkLorGe1w8aYkG/F2Ocv5R0DgWuLnvV3hWu3TJlChKddhHuYWW+Q4j/qUPr
	 VeZbuT9dP1n1L7cG27aX4+ptTNfi5mca0RD+YENQFTZHdyoo/zaIZX+OJewlxIlpDFQQ2
	 X2IbLt8MBh68jE9hq3A2m3RW+2SMVNYlS7A8QOLbPuFfIJWcra00LFbm71s/iCwRFtk4m
	 krl0OZiN5ubdtxadIwxS8PUqq54WKor1zpKeqLnhuggPs+Q1LBYtR+HhzqinMK8LKFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797616735;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Zivpvglv4hpkUd8r59WxCJAgYNe7pIFJsN5DfBu1e2A=;
	b=CgPmx63nJ3TQ6hxIEuQhu4ilo9kBfVxoLxoE1dkZdJQ0RqQlKmf09uL8q15lyjLOL4yp
	 B2ww6z9+pP82MWgK+mcpuDlJhY4EDKZRu5gGZMfD+MTM7P4fCGHEb2Y+c7bRFxXQ6SA6H
	 Ty94dleQGr55efym8NoBto2IhImtpW5mvLACFTutCFyl2e8KhEVOTH0FkTkUkHikVydsF
	 JSyKA/H81Zk9ty3gPKh4g3Za3PMUydJquWEWVjf9oNZ4cH7TMxSNrNN0K1lTsJvdGq5jc
	 HaKiDqxjaSnDaCgNkX3iHTToe+Z3uLmEftdGQouaThhCPiTNDvGXrRhYo/xbre8p3Hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hwRCX7LG;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89515606A32D
	for <cryptsetup@lists.linux.dev>; Fri, 18 Dec 2026 17:58:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89515606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hwRCX7LG
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bd8154f27bso19028975e9.0
        for <cryptsetup@lists.linux.dev>; Fri, 18 Dec 2026 09:58:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797616734; x=1798221534; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Zivpvglv4hpkUd8r59WxCJAgYNe7pIFJsN5DfBu1e2A=;
        b=hwRCX7LGocN6JJHsXm83/snw9YuBSlK/fCuQNkTrbgfk6ZAZ1W5lyc2u9S8dFuXgdM
         M2mhKuy3EBE98hB2xTnl6zGjtj0B857ZgmEvt12sWb865cX+cNsW28ftGgApU12IsceI
         InK4b5dY4+L51mEa34QSZZ1TQKrtERtlJV+VIN0NctPYIVYO702FGTXz0j965yKlEx1w
         rJRf0yGeBpzI0/85hbzUX4dCgc0rzMuvf2rxQEBrYVyzziwK9Jts7hULWrROxNccDUbZ
         Aey/XTb/wCJSEb3oxO8OWBx5vwjnPvj46/vgGk0mnwCF9STPws+wTRNwZ65i7XZklZZQ
         cTqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797616734; x=1798221534;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Zivpvglv4hpkUd8r59WxCJAgYNe7pIFJsN5DfBu1e2A=;
        b=LQWuXA9JctoDgoxsLBchESF7l/acJzqko6dCQ7KGP/j7vtasAroft1wcPUx3+Pekr2
         vo2dZyE+zWM4LVdtCfoWkQ02H/hZQ6v51FoB/DyfCz9a5DHW3kC934uOGmqVgEnQu70D
         ksYbYgWuzrTOzsBtCqeSD4LNS+KcvO0zaukbKsb3ZXHcUyZTQ9AdLTjLcgMhnKR29cgX
         HdphjO1HcpvuOxJqAYxhU1hJ75Zu79fYY9KtQ/xUBXolzTR6zpygXfsqzczBeygm2y4u
         3Y5A0O+R2qDl8du6Sp7LemXUf9Y+nOw/A8MiNE6fVps8YL0Mu91ojjq5qWx6U/3pF2E2
         u7pQ==
X-Forwarded-Encrypted: i=1; AL+hErEUiXZcTdGYIaeXX7nrynbTBDiK6a5iNPtRTK/tu6LCfHnaHjWJHipBP/BKsyDqA9lNquvjzds8d9Kc@lists.linux.dev
X-Gm-Message-State: AB4q+uEz4HIHoSe9yp3QmyP+vPONgirkcvumpapBELj5UQSxYoCxvmp1
	/HYRdG5tBvwgMvF7eSaKk/zV0kzEP8Aaytz841nuoV+Qh1pfSd3TIkjKyrdcJcf4
X-Gm-Gg: AZFdTZdwT2vH0V3S5I59SiK6a1BT1bWd4ju56igUbN4I+qRb7Z5A48hIcQPon+plnc6
	8IJvm6kM6woJ4IsDoRKVtLKJCV+vEGEKKUQSh1vKAloOFeIzQt5+/0RJDC7x2SD2mJ2MCLuKNN2
	ZgSHICaLCQg7grFCyNRrrSgkoi4hIMT0N1ywqmvMYPX7DtJR6vdxVQ0GPRvQ4gNZT/1G7mjRKFx
	mJsR8fqUtn/Xex+7OKkgFD854ZHR0m8eL3R+xLl5X46qu9Al4U2v16OblbF/gNvJJJDGU/kqE8b
	KlFJhSb8QnAGk+fCi3Mp5A77V0MzNsIBrzYKfrpauFkSHvVfM5MUM4zW+BCmMjFIQb0M/eY9OJR
	ZMcVmjEw1loUEhuKuz848G5N8uu/72RxzS+x2RYyHcPV6ouk17n8K1HKRjCDmwXstuyTQsfUZcV
	ZDDt2sqpE9JvSHm5CPuP//4FRXNsr31V2NcsdvkxQHCgr2xGxJaqOae0s0LZiRSId+ysdeQKr4f
	ospEhIOvy4TvsMrnqKhZZ2diKufJQOmglJlhyfEL9UhJEDX9UZkwREOYP78FrgHPU0pyJjriuGf
	HpDbC3MFntqP6iiFRN1YGPD2p26YwiDxH7+IoSrMu7pT29tYqBrTlsf6VPQagKr80ZCFENSYSog
	=
X-Received: by 2002:a05:600c:8b32:b0:4bd:8f32:ac1a with SMTP id 5b1f17b1804b1-4bda5f4d040mr54833205e9.13.1797616733668;
        Fri, 18 Dec 2026 09:58:53 -0800 (PST)
Received: from [192.168.2.23] (85-70-151-113.rcd.o2.cz. [85.70.151.113])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4ed191sm10059985e9.9.2026.12.18.09.58.53
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 09:58:53 -0800 (PST)
Message-ID: <8502d60f-9a75-400a-ac0c-81f9fcabc205@gmail.com>
Date: Fri, 18 Dec 2026 18:58:52 +0100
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
Subject: Re: [PING] [RFC] Native Multi-Cipher Cascade Encryption Support in
 LUKS2 and Cryptsetup
To: CLS Labs <cls-labs@protonmail.com>,
 "cryptsetup@lists.linux.dev" <cryptsetup@lists.linux.dev>
References: <OU6Z-GHRTOZrkH3NpeH7W-A2A_wabxCLxCPrhWMgl64UMPOYGQwemYxc5dr_5tE_5GLMxFNvA17dftGzEXK08ZVUrh2zxQ9OxN4dJSjUf3M=@protonmail.com>
Content-Language: en-US
From: Milan Broz <gmazyland@gmail.com>
In-Reply-To: <OU6Z-GHRTOZrkH3NpeH7W-A2A_wabxCLxCPrhWMgl64UMPOYGQwemYxc5dr_5tE_5GLMxFNvA17dftGzEXK08ZVUrh2zxQ9OxN4dJSjUf3M=@protonmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/18/26 6:38 PM, CLS Labs wrote:
> Hi,
> 
> Following up on this RFC submitted on December 11 [1].
> 
> Could native multi-cipher cascade encryption support be
> implemented in LUKS2 and cryptsetup and considered for
> upstream inclusion?

No.

Please do not send AI slop here.

Thanks,
Milan

