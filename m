Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.206.16.166
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798018723;
	b=1/s3sfedhpY4swU0YR8ZcCGH6BUAIk1XoOa/pvq9YwVuFUlhahQxItf7NNIsOdIoK5EZ
	 7joUl57MD3D9guttwDGWgTY152FNT3P9nMrWWXulwirmCpsYsSBuudMZvMzijc27Lz6v0
	 SSjuw9cGwFC5HtmGvxXe1Vc6QVF6RqghdUdFicFkUR0zt6oPqkqn6fmOnCGP2M7tBpQU/
	 JsWfyVSrStU5F5UMwLKNgvfeRNVB5aJ/Gp5iGEkIqKB0iXK+4J9HBccj+w6la+A5PvfDp
	 jsYnY8T3+cYZdfvna4/jns22w6e85lk0O6TIa8oKdamhb30CsN785KsDVBs25DCBkIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798018723;
	h=DMARC-Filter:DKIM-Signature:X-QQ-mid:X-QQ-Originating-IP:Received:
	 X-QQ-SSF:X-QQ-GoodBg:X-BIZMAIL-ID:EX-QQ-RecipientCnt:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:
	 X-QQ-XMRINFO:X-QQ-RECHKSPAM;
	bh=GV8dyHDNc3m867ohmjphJNCgM6JBBLuTxz46xDZoEX8=;
	b=C7PWWtMNsYCeMRUdoq63V+0oLavNuBDllZ+kAMrVU+1s/kWide1LQLdh1LbzQkXE7Vaw
	 3Tl/YQFoNSwBTquhjkUXgaAKynSYrvntCDfSY5ERQt/s4fX3Sr581Mq5eXm5Q4uYqlDmg
	 UyZbGPGREPd6vLe5YbIlbpQ3epdAfxOzKcpcGttyEwuQ+PHXAuLOzwGf+V+5ULfFX2LVz
	 66x5FqC6umaxGOLzsuMl3YryyvGPTS73+mzfktsjJYSdZ1kNAq9F58N2j5HD1/4NKDAsF
	 fB26LxvolSH/nG0kPvho50XiP/mxwGDDAihm3YECENN8tzEs+A+UyzH1cgdtiMx521Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=uniontech.com;
	spf=pass smtp.mailfrom=uniontech.com;
	dkim=pass header.d=uniontech.com header.i=@uniontech.com header.a=rsa-sha256 header.s=onoh2408 header.b=b6kPGrhy;
	arc=none smtp.remote-ip=54.206.16.166
Received: from smtpbgau1.qq.com (smtpbgau1.qq.com [54.206.16.166])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57DCE606A33D
	for <cryptsetup@lists.linux.dev>; Wed, 23 Dec 2026 09:38:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57DCE606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=uniontech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=uniontech.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=uniontech.com header.i=@uniontech.com header.a=rsa-sha256 header.s=onoh2408 header.b=b6kPGrhy
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=uniontech.com;
	s=onoh2408; t=1798018711;
	bh=GV8dyHDNc3m867ohmjphJNCgM6JBBLuTxz46xDZoEX8=;
	h=From:To:Subject:Date:Message-ID:MIME-Version;
	b=b6kPGrhyIuALk5WWYRDjS0CE1ZWcQXs6j+cVZhvoWPdSnvZBaAe9neXFilaOtODfs
	 2U4j5vQ+jhycySef0NT/foVw4CTNRkujqAg/N9Klzp3BeEYVTRVKx1FGk0gFudP/To
	 Go/4DXqmXcYeosfN8jm2tqHaSu2VKlgUYAPhBDU0=
X-QQ-mid: zesmtpgz7t1798018708t21b8fa41
X-QQ-Originating-IP: XGliV3MvK4/jSKDVZ4CFMtMcDftuXsUWk/92juKCFhA=
Received: from uos-PC ( [113.57.152.160])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Wed, 23 Dec 2026 17:38:22 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 8483186148820183668
EX-QQ-RecipientCnt: 2
From: Liang Bo <liangbo@uniontech.com>
To: cryptsetup@lists.linux.dev
Cc: Liang Bo <liangbo@uniontech.com>
Subject: [PATCH] reencrypt: Do not run PBKDF benchmark for LUKS2 init on certain conditions.
Date: Wed, 23 Dec 2026 17:38:13 +0800
Message-ID: <58F55A37508E1A9F+20261223093820.338543-1-liangbo@uniontech.com>
X-Mailer: git-send-email 2.50.1
X-Mailing-List: cryptsetup@lists.linux.dev
List-Id: <cryptsetup.lists.linux.dev>
List-Post: <mailto:cryptsetup@lists.linux.dev>
List-Help: <mailto:cryptsetup+help@lists.linux.dev>
List-Subscribe: <mailto:cryptsetup+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:cryptsetup+unsubscribe@lists.linux.dev>
List-Owner: <mailto:cryptsetup+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpgz:uniontech.com:qybglogicsvrgz:qybglogicsvrgz5b-0
X-QQ-XMAILINFO: NSEFX6u+4l+Kbiq/vCPDFe0S8qNTvzkFQL+XxJ4j4EPXc2rECIUwc48u
	tvrYRoWx8FtmR2PbVh/ZnyfhBVWWjfO5/stXfLpILV/ZGQ67S29AjMG3dIgdzkq+UGKQadX
	ARHZerl7xpj7IQD9yPOicEm5qoF+bBjwzpSIQKkmf/eMAhTpL8M0Sfb0jOqiV6GALrd4SKI
	YLrYo0TOA4BbTHSMVODQCeso69JzHfi1WfI+RwBXCQEjlwcs3COylCt+4To6/OoDvh139lS
	pMSB8B0hOiwrRTNmDnGngPkONsGv5PpWoYtkknXoAvLgKQSnVnCU52/FgEt5WPz0TA5QvqI
	cozEPGRmJGH7mI5HDX1dV+N1LBaz+karEAYCbuoaJPd3T/1DtzyOwYig0lADHpdb77eZ6VP
	SnMFgYTCWCw84m5AIPEv4oYJjW2bDqp3DvEOR+Xm84NQQGkPd0BP2P+EogNc6naHPb6+TYY
	XkludNufE9gIqA1AoW62KPdjWs8QSlxWvLIjcmh9CnVPU3NSe7ch3uJGbjO5xKHCQZkkLve
	iWsJTCkukthAmzibs9MyovycGxsg0LZqATz3yCKP3d7vpatGNzwkTqX47FUnJpzGCZiS6BT
	nRXq+BF0PlWzqneB25+DPewImNhNWo3RyosXsY6ZqwMN9f6bs6Kiycp5/bw+rILOqVksRsp
	itgYnGtvYBzMaynfku6aBZjxqIBTqZ8miUzTqhLpKoy4+PgELMaMNNWz+R4RRkdPf+nv70d
	FtlYN9G9rtygotVDxR0ynQEE/EMn5/klEkYGai27WZOzt106l5PyTDIIFZ5kbfAxSXZC1ug
	RVBWp3VNp8hWgSfG6Cuax3dmHUvD7dqUO7dpTYe3JXIxH1kupT2JAujmbpEpPnknjEgABK0
	X0l+gMMURsbMTfQnug1eDhTeRx6Yu8kRPPEe2T1BqRKuDdCJzVFkJR2M7eVLHLhz3EpuNhE
	Gmb/59ofy0/U714jt8gx9rTus+oQ1PGlzqjFZfOqXgLfPZKSXhtckoH9R3XWtmvF9JXlo5F
	GX7MapJQ==
X-QQ-XMRINFO: OD9hHCdaPRBwH5bRRRw8tsiH4UAatJqXfg==
X-QQ-RECHKSPAM: 0

Call set_digest_pbkdf_params() before crypt_reencrypt_init_by_keyslot_context() in the encrypt and LUKS2 reencrypt initialization paths. The verification digest then reuses the keyslot PBKDF parameters with CRYPT_PBKDF_NO_BENCHMARK unless explicit PBKDF options are provided, avoiding an unnecessary benchmark during header initialization.

Assisted-by: Codex:deepseek-v4.1-flash
---
 src/utils_reencrypt.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/src/utils_reencrypt.c b/src/utils_reencrypt.c
index f423e428..53f72425 100644
--- a/src/utils_reencrypt.c
+++ b/src/utils_reencrypt.c
@@ -815,6 +815,10 @@ static int encrypt_luks2_init(struct crypt_device **cd, const char *data_device,
 		params.data_shift = imaxabs(data_shift) / SECTOR_SIZE,
 		params.resilience = "datashift";
 	}
+	r = set_digest_pbkdf_params(*cd);
+	if (r < 0)
+		goto out;
+
 	keyslot = !ARG_SET(OPT_KEY_SLOT_ID) ? 0 : ARG_INT32(OPT_KEY_SLOT_ID);
 	r = crypt_reencrypt_init_by_keyslot_context(*cd, NULL, NULL, kc,
 						    CRYPT_ANY_SLOT, keyslot,
@@ -2137,6 +2141,10 @@ static int reencrypt_luks2_init(struct crypt_device *cd, const char *data_device
 		r = reencrypt_add_new_keyslots(cd, prefer_token, &kcs);
 		if (r < 0)
 			goto out;
+	} else {
+		r = set_digest_pbkdf_params(cd);
+		if (r < 0)
+			goto out;
 	}
 
 	/*
-- 
2.50.1

