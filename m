Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798117997;
	b=Ib9auz+AOZ2x7iHPlPaZA13oqKBe5am8mcVXnYQnp5fxjsxQS/pjr+uD1V0384KetZgP
	 tNlxG26sllNWqF9nuCadMSEWwwOVt9CE1hoP1XuuSP7vF+vNyRFgAz4CTU2MDO8IKUhIv
	 pntB5kKSJKOsycs2hs56fM9faB2YsEYdSQpJoNc4wDskAZ97jV/IsxdYtU3MkDwiUqO07
	 bqTA9ibHwPgY4WKuaBmaXDQkOngzcSkzlpBhLXq3RzuIKJHiWS+Dqho1ARzMzjqEtgX7F
	 ZfGEwIJGH17IEcPddQEtXm7jVfBDDs6HHzgJFwyHokdUUZs1IjTfHLFkn5AxOcZFd1g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798117997;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Content-Type;
	bh=ozrS0dqNC9xjyalV1gD+FIlDdtsOlYzpsh3ybLqkL7A=;
	b=V03HMcHzFG6+SLBMY0gq+b06AdKTzoVDqnctx2O5f62haNhCGq1/bPW2AgV6rItWgurZ
	 /J3gsQkpTf7z4taQTxYZkRHwPNolH9D1Co2olLLMpIaESniBesPGxzZ8JeyTK1irq8HGV
	 chYRTbnISTrzoyMCzO1/zK0AGULINXSXk+Hjv+iM6K/UiHroEcZtX581r2Qz4ctqJ3h24
	 WHHFLfLwZ8E2qmZ4HWGG84c5UojK41LhY57So+GVeiAtmTI8ym3A9+1G0cWl8jcqF8GRk
	 hK58/FVZgcCoc0enXzQ/vu0HxTagqBeuAh8KzMwmFXrMZRdsuTGlEIoeqzC+jppaQhA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=md+bi9AV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D36C9606A31A
	for <cryptsetup@lists.linux.dev>; Thu, 24 Dec 2026 13:13:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D36C9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=md+bi9AV
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1b5d5f3d5b8so1793069c88.0
        for <cryptsetup@lists.linux.dev>; Thu, 24 Dec 2026 05:13:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798117996; cv=none;
        d=google.com; s=arc-20260327;
        b=JFzYXe3+cZcZWgi3mQKkahG6WdpI5CGLxpwzSp4KVg89QsSrvi7L/XMK0OUTOJipmJ
         a2p986GdM5yJvmF23fDqisu1Y+G+Ru7X9t+xv9cQ9Tg1ruJOZnaHAs6BZq16s3u9oOkO
         1a+sBzAw6WGh49x7ofZmd/gHaSUn/4ACTVQcKTGh1LWDSqDZO4NkvPWFWlIqLxG7nmvE
         0a7SqKjCR/1cy7+8DBi+4cDK6xChmDTu2Or3h7SnUJIcXNStIUQW5r4YqHa8Lzx7JEy9
         /bOzpvUCriU/qlj6F9Pif5eWzNBpJM53XgzLSzczjFtc4ctQMq4lXO3Z/LLrey3o6xk3
         uu8A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=ozrS0dqNC9xjyalV1gD+FIlDdtsOlYzpsh3ybLqkL7A=;
        fh=utADXtLkPiKS2hXB71aeoagFkVnFKmPav6Pf9j2RSNc=;
        b=nsTUvDaTnXgqJnlr2B74IZt99zzTKhXolVradY7Lvkgo/K9FXi1Ux9CmMjG4ZLPbLf
         XdRTGtSLEfX9T77J74GV7fmDp3wrc5lDUz424k+gt2uu1Fqmy1OORL7cyDOgwXwlinyJ
         OM93Pl8iao3t/PE/lZbs2RNtnnv8FQO4JTSTVhMhXEhDM03G1djnQOqXdc1IqbQ0+Hh5
         XA2hrgu+866nDwQDuwIaGV5oTi7DVdTD9UF5sbaX8H41O361HhtBpWhnuiY/oZwFbMhS
         IwZW8PUEObHgn+JNCBM2/eg1M41vW2pLICSyjNULY1RHQWo7Y2gxZgqP/NLRqbPC7CDg
         GW2A==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798117996; x=1798722796; darn=lists.linux.dev;
        h=content-type:to:subject:message-id:date:from:mime-version:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=ozrS0dqNC9xjyalV1gD+FIlDdtsOlYzpsh3ybLqkL7A=;
        b=md+bi9AV1AX63zCM/MXyOCOfcrfbDsmEEybpHz2dNIKQ9K05zrErX9tPgVJv/lz7mi
         T6/ECzVC55uVGppXrl7lpvaEuKy64DtITJeBQqTssNz6e5SLEBFVoUG7mPZZJpkc0hEy
         O/cAUh0hSzw7kioCLjGSjOfRGXTWF2vh0hWulxu/kuPgOr+kEDgLEDVlbTqQTGrIsfhp
         DA2Nkh17oUllHpZREmN4Pe5wWMNdo9l6cKIU/5/ywJrCG9f8AxrzXVsTo+YV5ac4Zydy
         fuETranxPDNhuoZnkcoR/ldG6aeFpTCABQ+1Kk4DV2tiAfO69YUavVPezjCOb5JzCvoM
         HKsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798117996; x=1798722796;
        h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ozrS0dqNC9xjyalV1gD+FIlDdtsOlYzpsh3ybLqkL7A=;
        b=wHBiNh+jBsn3trP34fw09dFcCS5NtKLbbMlvR5n6EGMUdY+IBbo8Wfoabx9fpV01Ey
         CrpFsZCPC26f+eK9WCsoVWj7cG6I8QmOuesEmL34gdDZcqIE8YMg5fGy63nKI5yRIHXW
         PSSOBoCN9onLJx4RaRpBO3xq1nJOjY+5TDlH/m/5Qer3xaMScb1Mq4XQxXbOSK0cC1wU
         KEEADpEuSSLwAZ+fxhiOL0GGe9KV3/pOfhaXp+fdZkScpypA9TYOV1ocdEsW/K7tbPla
         wQ8Ane3T0UzKgz2xllnrMlvf6xcys4I7Q65wRPgIkkasyNMfTuRQl9l88Zsspg3Cge09
         tr7g==
X-Gm-Message-State: AB4q+uG/BpepRz2J2xgHvoZOERiY9USqxZdAx+KCeRdFRITcQwrYMnaU
	An1sVsLJezzLqh3lKRqq8CFODTHN+2J8gd1t2nZ4bkB/lcODsKeCUTCnwlHpvmbRSzkY1A2z/Rr
	Tqy64lI5VpgiyO5aEvOJgK1TbhgPrNs/KoIj6g/s=
X-Gm-Gg: AZFdTZcJxueRZu4A14UuOu7sS7zG8e8nt5xtC9JR9+tOdg/Bcy4UpYvVvYofJaxvsdz
	IwTMwdiW/qSuJY1gXkub7f4ZpUERIMcjL6QbugnpzC0wrGuly8DGsm4IIPtF/43Yu7Fz6e6FWzW
	kK1uPuFDIvw7irkj8yVcRtIXplNhGqGpSTAG8DGL1W2Ark2+FTN0cx2tnQxTcQD6kr15/eSDZHz
	U6GW/J+illABlfSv3YmFb2xa1n2jotiGgTNfmKJY+NnjzfDArlasNAjLmA+53l8XEgcgbattwIL
	P+WZPY0cnOAWirkHw3DSwZ8vFhrJ6tezTaAj7z/3YyRJO5pnl2vb+EBYCw7Mq3Qb9t4dERgN9uq
	/sq95oAIblZqFmWNu1L2lrNxJzGSmZbRigYh0v3BR61EWsR4dcpmiaJhwp1m5ASNddVdvrjroNm
	JIHpjVQg==
X-Received: by 2002:a05:7023:e46:10b0:1c4:2ae0:8f0d with SMTP id
 a92af1059eb24-1c9b94df539mr8213788c88.26.1798117995826; Thu, 24 Dec 2026
 05:13:15 -0800 (PST)
X-Mailing-List: cryptsetup@lists.linux.dev
List-Id: <cryptsetup.lists.linux.dev>
List-Post: <mailto:cryptsetup@lists.linux.dev>
List-Help: <mailto:cryptsetup+help@lists.linux.dev>
List-Subscribe: <mailto:cryptsetup+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:cryptsetup+unsubscribe@lists.linux.dev>
List-Owner: <mailto:cryptsetup+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
From: Jamal Issa <issa.jamal1991@gmail.com>
Date: Thu, 24 Dec 2026 15:13:04 +0200
X-Gm-Features: Aa3M54rvdWP19rtSrCta2ls-J5-xdbWZ8nuGdimpnCjazK8QeUoKDbT1ZW9UC7c
Message-ID: <CAAHb0hO49ay4ADiNC=v5UGmkudfqc+RrECd+HqWkPRHQ2JWOpg@mail.gmail.com>
Subject: LUKS2 recovery after accidental Windows GPT initialization
To: cryptsetup@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

Hello everyone,

I accidentally initialized my LUKS2-encrypted Kingston
1TB NVMe as GPT using Windows Disk Management.

I did not create a new volume or format the drive.
I immediately disconnected it.

I know the original encryption password.

My investigation produced the following results:

- Device: Kingston SNV2S1000G
- Capacity: 1000204886016 bytes
- Logical sector size: 512 bytes
- Cryptsetup version: 2.8.4
- Both LUKS binary header signatures are missing.
- Readable JSON metadata survives at byte offset 20480.
- JSON document size: 736 bytes.
- Keyslots: 1
- Tokens: 0
- Segments: 1
- Digests: 1
- Config entries: 2
- The referenced keyslot area appears nonblank.

Cryptsetup isLuks fails with error -22 during header
loading.

Cryptsetup repair on a disposable working copy reports
that the device is not a valid LUKS device.

I have preserved the original NVMe and a verified
image of its first 1 GiB.

Unfortunately, I have no known LUKS header backup.

Is there a supported recovery procedure for this
situation?

Any advice would be greatly appreciated.

Thank you.
