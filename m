Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798020767;
	b=yrgyn3/IWSaBV0EUPd4dkZkY2bVFJuSNhNE0wrrouaBypAe7mkCQozbHTlyJj1RheRXd
	 0yMdnNZHCPG9DXncK/BpAWpoC70cT13aMsGv/r7xIC7DM4q0qlBPy4wINvtQs4bhA9xbW
	 SaQCpuYjvZ5Ta4ljbZCi6q9dsZCxZjNPqi41kvZ5bCqhVEz/XvRJh3fAmmERFHYNKc/LU
	 PS+8OgMKSVeSInPRloRiUnuiiOd9gCasC1mjbHeo5Ub3YwP6qn/oRZL+Nmulg7qlHCp2v
	 tmpNNs62u3z9nWZHLk9suTZ8kKZHEN0HCSz6j/3Zla19x/AgWSQWgwCUti+w6/zCQsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798020767;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=YN+/c2qrbnHL+hGrN3yuJBDyA7tNamCm8PSCAepkHs8=;
	b=UHlX8L0NlOaeRgEBw6frOKnCS3AkpyoGUDLbcl7dRPsaOBjvI+8OAG1ev0hSVx5mGhXS
	 YShen6vu0G519FYFYJiSrsifNvzqflnrBZHfR6S5J6sVBnmNX8N7M7Mrh/Gt3ngKOUfI3
	 ATniGZsCY87axoUvIS1+5ZELZaKJ6b07/rfgO7X4Jf/20AG596OPTF7D2XvFuV1DbJDxe
	 qhXbpH7xiPugkeZOGtG6vQiKBmM8ys+as7g5q08dCJRvNAKOrMnkpeDq4Jo41gc7DFI8S
	 J29pzD90dYXXPiuvwAMFpHIrv7XajyZAm9qXXswsx+dBS/Zs7ar5Vj99bJS9o+adJyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nxkqAJLQ;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA83E606A33E
	for <cryptsetup@lists.linux.dev>; Wed, 23 Dec 2026 10:12:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA83E606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nxkqAJLQ
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4efce145bdbso965701f8f.0
        for <cryptsetup@lists.linux.dev>; Wed, 23 Dec 2026 02:12:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798020765; x=1798625565; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=YN+/c2qrbnHL+hGrN3yuJBDyA7tNamCm8PSCAepkHs8=;
        b=nxkqAJLQyisn3Yl6eWblMPpJUENtQiEzx81W4H9exNdRPChgF4rtSpwm+aBvSt+gZV
         25VXP/3E3XL8fu2N/vRnL9f/Wfwoc6oUwb8r8S0+GInmXEQALzO6BRkQ7l/9NVLlqL97
         HKrGart1yS1E1pSYRcug209+kbvrO79JcZ/RlNSDy06otV7pnWKw2B4Nrp1noMVwG74V
         nNPkbvO4sC255PIH1BDVLt4GqyN0ef3I2xFoGT7SNnbnX1Qsj3YVGSagSrayQg9nBR83
         CowLedAaI4axn/xiEc05iBwlsy9lQ+VVlWf6LamCd5UkGBBAegOzgk8cYjBjjUxQbSxo
         ltJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798020765; x=1798625565;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YN+/c2qrbnHL+hGrN3yuJBDyA7tNamCm8PSCAepkHs8=;
        b=ZftX6qq7tNC8f8xydOeQ3XalpMOGPVMDnWeceLf/RjddJI9LfVGSXc7pdl8y5zaD7s
         50ERSaCi3XvVAti+Lqa20dHLJNY+QaYKBNLoT9kzCcCk5WeHXPl2A00TkRhU9YkBpmBu
         m6wekPhBUpamjUM3yuJltYjTBDPo9M/9QP1dcLtNu5bpgw9oORd0dONgzNAzXGe+RvPV
         pT9gbbaaxJbTVWRhEtxV5sCbZuxLHX/l6GSvOqS9LJtoJWcVQ/w3Pj1PFjbNQVqKxpl4
         F7e47XM3kFi5WuowWJiTRrTogoKbN6uZnXg+e9RUIXjTkuU/kVS6uDtK0a4vidQuC+7Z
         YJsg==
X-Forwarded-Encrypted: i=1; AL+hErH5EE2e8P9IB9h1Pgzll6jhRUgHsh8hRcwfN0iAKqYRC1L2WUbuBcbI0u1c1Y1cU/9Y9WdC79QaZSEI@lists.linux.dev
X-Gm-Message-State: AB4q+uEM9WQ0v/8ORgrmOMx/nBKmJIMLNsNo7Aw3kuPVKfSriYjpOzGd
	ia1A0vH1DN7DL5CAoDRUr7VzGfRLRrlAGzIX4OW4J+8JYiSrriyb9F9t
X-Gm-Gg: AZFdTZe8PS2GKYyFgiu3+WIOg71LuA1KTzLO6ekEURiW7ESZmFYg7fIuSjz0aMZRkzc
	moBnMw86EaHxT27mnlGfosvxAlciAcd6KBb7S7vJ56SoJeaw05zCM/8kU9oAETDaBS9RyRBgsVs
	6XShWu3ukpenJflFDok+Gz97IGlbJAi7XgaqH7sYeUX1lGwNFvG58UT55uMNi5vlUXywF9gk82J
	8x5sh55R+6sVsE3+1fHfzlkW1+FoFSV7A+UAJI/9bPZv3x8EjMvTcSvCdM+uwin/YRfYyFCmstz
	PfXIh1UzfWf9cEBpiEITHE1lmRi2NevrmJKq3a5JDJV+5InWM/osuff1MRT/H6E4PbqXPFV4lAP
	OtYVTnXSbT//BsOtuyx4CFi3s3fHEVb7fns+QF1fAzgHsLyuug9j7pBHreDkiyNGJCWrHXkfsPS
	SE5eEoDeTYR8u4EgxxQfst7sYIummEdcNVTrI5Hg33b89IPb5fR4ydRtg5S68V8F077VITD6/qy
	F4kxyK/nAYZ/9gPPa8qVIWzI3HnoQUnaLy/QyOvzLZg8ZJuiRaRfppcgPlwfA1Fk6mHMqMqz1iX
	OGLGXSFGSHjDvkaij39cePctk2y+afkmNPRa5ZfBdMKjFqfICT5tDJB0RVSnYzLkcFLrO8FFgMp
	7hFli4uF1IEEeysmFc94G
X-Received: by 2002:a05:6000:2381:b0:4ef:fa41:79e0 with SMTP id ffacd0b85a97d-4effe7c2e6bmr8874164f8f.16.1798020765104;
        Wed, 23 Dec 2026 02:12:45 -0800 (PST)
Received: from [192.168.2.14] (85-70-151-113.rcd.o2.cz. [85.70.151.113])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f13e47cc58sm4962726f8f.36.2026.12.23.02.12.44
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 23 Dec 2026 02:12:44 -0800 (PST)
Message-ID: <87a89242-d41b-412b-8255-0d6962331e3b@gmail.com>
Date: Wed, 23 Dec 2026 11:12:43 +0100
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
To: Liang Bo <liangbo@uniontech.com>, cryptsetup@lists.linux.dev
References: <58F55A37508E1A9F+20261223093820.338543-1-liangbo@uniontech.com>
Content-Language: en-US
From: Milan Broz <gmazyland@gmail.com>
In-Reply-To: <58F55A37508E1A9F+20261223093820.338543-1-liangbo@uniontech.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi,

thanks for the patch, but please create merge request in project as this is not a trivial contribution.
https://gitlab.com/cryptsetup/cryptsetup/-/merge_requests/new

There are some recent changes on main, so it is important you base it on the last main branch commit.

Thanks,
Milan

On 12/23/26 10:38 AM, Liang Bo wrote:
> Call set_digest_pbkdf_params() before crypt_reencrypt_init_by_keyslot_context() in the encrypt and LUKS2 reencrypt initialization paths. The verification digest then reuses the keyslot PBKDF parameters with CRYPT_PBKDF_NO_BENCHMARK unless explicit PBKDF options are provided, avoiding an unnecessary benchmark during header initialization.
> 
> Assisted-by: Codex:deepseek-v4.1-flash
> ---
>   src/utils_reencrypt.c | 8 ++++++++
>   1 file changed, 8 insertions(+)
> 
> diff --git a/src/utils_reencrypt.c b/src/utils_reencrypt.c
> index f423e428..53f72425 100644
> --- a/src/utils_reencrypt.c
> +++ b/src/utils_reencrypt.c
> @@ -815,6 +815,10 @@ static int encrypt_luks2_init(struct crypt_device **cd, const char *data_device,
>   		params.data_shift = imaxabs(data_shift) / SECTOR_SIZE,
>   		params.resilience = "datashift";
>   	}
> +	r = set_digest_pbkdf_params(*cd);
> +	if (r < 0)
> +		goto out;
> +
>   	keyslot = !ARG_SET(OPT_KEY_SLOT_ID) ? 0 : ARG_INT32(OPT_KEY_SLOT_ID);
>   	r = crypt_reencrypt_init_by_keyslot_context(*cd, NULL, NULL, kc,
>   						    CRYPT_ANY_SLOT, keyslot,
> @@ -2137,6 +2141,10 @@ static int reencrypt_luks2_init(struct crypt_device *cd, const char *data_device
>   		r = reencrypt_add_new_keyslots(cd, prefer_token, &kcs);
>   		if (r < 0)
>   			goto out;
> +	} else {
> +		r = set_digest_pbkdf_params(cd);
> +		if (r < 0)
> +			goto out;
>   	}
>   
>   	/*

