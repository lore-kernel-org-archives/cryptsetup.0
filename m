Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=23.83.223.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796165175;
	b=UWounI/bjRsT+5tGKBgS+27QIk9KGM1zJwce4Cza1ykz+6BsA0RTYWruqBoB4RXRY7VR
	 1mrZamRy88UFUOFxcs2+JUIBezhBeKmS8q2yaVKmIYRGekD+g6LahSrfOx4vi/TTV48kc
	 88cGEnppNTxmmkH8RC9QhN5D1kt4AzERIX6/s7PQucXXcstrAHxySAnLoCwoDScKougsK
	 qrYgw42vthCc412BQAr/RlOpMdFfEf4zS+DCTePpp8nmdFNQ0yMNq2yX4eTR5eK/R3S8c
	 UgKLA8QFmscKxyf4JU32zBaI0wm8LQd9AszZRrge6uKqK1UFbaN7jHQAs6Yrv72o1vQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796165175;
	h=DMARC-Filter:X-Sender-Id:Received:Received:X-Sender-Id:X-MC-Relay:
	 X-MailChannels-SenderId:X-MailChannels-Auth-Id:X-Cooperative-Versed:
	 X-MC-Loop-Signature:X-MC-Ingress-Time:Received:Received:Message-ID:
	 Subject:From:To:Date:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:User-Agent:MIME-Version:X-AuthUser;
	bh=YqT1NX640YO7+lwXERf2vr6F6ZcUpXSTKKXrjM0LUHQ=;
	b=vtUky7zr4FHCEIEt6bRKXbDq3pXS1pFTrXfzFmAm43aGxr0i87SHft8JKWJWn5ZTnJyn
	 dCBD/tVsPlq77jtyKQcaGowlanMIKibnqqdX0sx+tlX20w/hxcSO5Sm5vxP6QE0mwsRcJ
	 pMsNPRo/X/2R4XcXzFrUlQS1uSzVJq1vF7KB9VCWSKPUaYtjTaMPaa3SJr2Gy6RFE9BjT
	 uMoQx8WBSW932eQzyhz6q63nBsIKc5ivT66wRqdTEfSwLnp0fIP1NYDmkX0doiafuCh8l
	 orCnsEl/fM1PF6227QtwHX8iaoZ41QqHBAXLSbnUQQiUR0TWRDM6cnrC9vkOpl5hQzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=scientia.org;
	spf=pass smtp.mailfrom=scientia.org;
	arc=none smtp.remote-ip=23.83.223.169
Received: from slategray.cherry.relay.mailchannels.net (slategray.cherry.relay.mailchannels.net [23.83.223.169])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 829C6606A31A
	for <cryptsetup@lists.linux.dev>; Tue,  1 Dec 2026 22:46:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 829C6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=scientia.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=scientia.org
X-Sender-Id: instrampxe0y3a|x-authuser|calestyo@scientia.org
Received: from relay.mailchannels.net (localhost [127.0.0.1])
	by relay.mailchannels.net (Postfix) with ESMTP id 431894C1D11
	for <cryptsetup@lists.linux.dev>; Tue, 01 Dec 2026 22:46:08 +0000 (UTC)
Received: from cpanel-007-fra.hostingww.com (100-96-21-188.trex-nlb.outbound.svc.cluster.local [100.96.21.188])
	(Authenticated sender: instrampxe0y3a)
	by relay.mailchannels.net (Postfix) with ESMTPA id 94BAB4C1D7D
	for <cryptsetup@lists.linux.dev>; Tue, 01 Dec 2026 22:46:03 +0000 (UTC)
X-Sender-Id: instrampxe0y3a|x-authuser|calestyo@scientia.org
X-MC-Relay: Neutral
X-MailChannels-SenderId: instrampxe0y3a|x-authuser|calestyo@scientia.org
X-MailChannels-Auth-Id: instrampxe0y3a
X-Cooperative-Versed: 39c81a517b95f3ef_1796165168108_507918111
X-MC-Loop-Signature: 1796165168108:1707315948
X-MC-Ingress-Time: 1796165168108
Received: from cpanel-007-fra.hostingww.com (cpanel-007-fra.hostingww.com
 [3.69.87.180])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384)
	by 100.96.21.188 (trex/8.0.2);
	Tue, 01 Dec 2026 22:46:08 +0000
Received: from p5b071739.dip0.t-ipconnect.de ([91.7.23.57]:62308 helo=heisenberg.fritz.box)
	by cpanel-007-fra.hostingww.com with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.2)
	(envelope-from <calestyo@scientia.org>)
	id 1xYWbq-00000007nA8-0ybU
	for cryptsetup@lists.linux.dev;
	Tue, 01 Dec 2026 22:46:01 +0000
Message-ID: <9bdaa2de95cd36bf0203d812273b5f9f1ecd47eb.camel@scientia.org>
Subject: Re: cryptsetup 2.8.9
From: Christoph Anton Mitterer <calestyo@scientia.org>
To: cryptsetup development <cryptsetup@lists.linux.dev>
Date: Tue, 01 Dec 2026 23:46:00 +0100
In-Reply-To: <e920e6b4-c1a0-4e38-8099-739d6dcd1621@gmail.com>
References: <e920e6b4-c1a0-4e38-8099-739d6dcd1621@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.62.2-1 
X-Mailing-List: cryptsetup@lists.linux.dev
List-Id: <cryptsetup.lists.linux.dev>
List-Post: <mailto:cryptsetup@lists.linux.dev>
List-Help: <mailto:cryptsetup+help@lists.linux.dev>
List-Subscribe: <mailto:cryptsetup+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:cryptsetup+unsubscribe@lists.linux.dev>
List-Owner: <mailto:cryptsetup+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-AuthUser: calestyo@scientia.org

Hello there.

With in particular that OPAL attack now being known but 2.8.9 still
defaulting to not enforcing the hash requirement... doesn't that
effectively widely open the gates for that very attack for all
scenarios where an attacker has somehow access to the underlying
device?

I mean this sounds as if might effectively break the security model of
quite a few people who do FDE?

If an attacker has physical access, couldn't he just forget the meta-
data so that cryptsetup think it=E2=80=99s an OPAL device sends the key and
that is intercepted on the physical level?


Regarding all the other issues=E2=80=A6 it=E2=80=99s a bit difficult for en=
d users to
actually asses their impact, so could you give some guidance one what
one should do now?

Some of them read like mostly in-memory issues, so I guess one can
probably say, they=E2=80=99re not really that extremely relevant, cause if =
an
attacker can already read/tamper with your memory it=E2=80=99s anyway game
over.

Some seemed to involve forged on meta-data, which means again that the
attacker needs physical/offline access (which is however the very
scenario FDE tries to protect against), but other than the OPAL issue,
these are - AFAIU - at least full fixed now, right?

Did any of them (other than the OPAL issue) allow passphrase/volume-key
leakage, e.g. even to disk?
There was one which mentioned something with plain text, but I'd guess
that=E2=80=99s only about the previously existing plain text when encryptin=
g an
unencrypted volume?

Should one perform any steps now? Like re-encrypting with fresh keys?
Or manually wiping some areas? Or anything else?


Speaking of wiping=E2=80=A6 it was mentioned several times that now things =
are
wiped, but especially on flash drives, isn=E2=80=99t wiping anyway mostly
futile?


Last but not least=E2=80=A6 I was merely wondering, don't all the meta-data
related issues indicate that, cryptsetup should rather never use any
non-signed meta-data at all?


Thanks,
Chris.
