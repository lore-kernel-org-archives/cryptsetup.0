Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797615530;
	b=JynggT4vqSs3aNia8ejfPOyZ6Uc3YJpPs1LpScxQ4XgAXElLZQWRRZk9xxOHbAaiJ2+u
	 eQxKRqDQ7qwUtNKjN3+YHfYXUay/EinNBWphWr8m03Gmdt7E8Roa0o6BvHE6y7Om3pGZn
	 4svruJWFHLCiF2ir2dK7oNWAkAsC1Mn5IxJSibk7oB/WvpZ2GMNez/CvkqoAGPQzoEmxH
	 IvqhETD0BS7MVHAweSRnpN5F4JRIq/OrIFWObCCr60gNgYokMzSRksU9PLq5EoZoPP5kG
	 8f3Xx4jf70HSJGBQxb0GGuM6T/RUAzMM8f3bf5nVyrxthZditt5RSNqidXdBGIx73kw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797615530;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=vr1XQZxe2lcXE7SpvHFP/eI665NrIerjldQKjzuAFfM=;
	b=qkw05RJXZTElafOxxEiw1GX9FQLlm4pwOkUvOco2/ccDkbBEh/+V8gDZfIef7YJ54wl5
	 6h0kjY9gbuJlI6NffHvL2qcOJAKN6g0AtdG5ofAOh9ELNY0cBfMTP2Be3nFZ+UCTMgVfo
	 2J8dmzaZ/h40376Jvu3cbLCH2wan35k1Xg9tqGYUY3xnzLZwTwdy84V+FQZy7guU9aZxW
	 5Ln54ZI2wfXBb5UYLeyLVDxoqrOB/jJBVzU7IkF75Y64uiVkr6i3OnzmxbUQOo4qSzce+
	 iLEY3sg8ZBcpX8IL8cIzH8SVtqverpyax8MQqOu48geMhmDgc8TYNciKXbOe0PD4p4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=WFeDzXzP;
	arc=none smtp.remote-ip=109.224.244.30
Received: from mail-24430.protonmail.ch (mail-24430.protonmail.ch [109.224.244.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E937606A32D
	for <cryptsetup@lists.linux.dev>; Fri, 18 Dec 2026 17:38:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E937606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=WFeDzXzP
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1797615518; x=1797874718;
	bh=vr1XQZxe2lcXE7SpvHFP/eI665NrIerjldQKjzuAFfM=;
	h=Date:To:From:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=WFeDzXzPxWxqpqUrnK8zfjp36OoRwCuZdT3TIRqoKu/zMdcajTVBkOyxP+ZK2xtc1
	 RCukRiaqb0Bf/TUXJBTDXmyCciGdBWqElzlsY6LBQCXrrYDsLHi0s5WrO9jML0LFNa
	 E0TnLm3TiZrj0IyljI3BnXrAWHelEAADg5Mh0TtjPbbrHTVY1sbAQ6bXc/KwfcOWut
	 iIZbsQZyQe8hVN3kZ9Fr2y0bBdTmcwmYI03MdTOxEglmCGSPYHTkmC4NEiVIuiTDFX
	 t3CBe1Sk2C3qU1bV8JK6TwdOlht0L+yJktyh2T3PzdYCTu0nx7nkaa9pzA78Xq38FA
	 VhAActV4Gj0ZA==
Date: Fri, 18 Dec 2026 17:38:34 +0000
To: "cryptsetup@lists.linux.dev" <cryptsetup@lists.linux.dev>
From: CLS Labs <cls-labs@protonmail.com>
Subject: [PING] [RFC] Native Multi-Cipher Cascade Encryption Support in LUKS2 and Cryptsetup
Message-ID: <OU6Z-GHRTOZrkH3NpeH7W-A2A_wabxCLxCPrhWMgl64UMPOYGQwemYxc5dr_5tE_5GLMxFNvA17dftGzEXK08ZVUrh2zxQ9OxN4dJSjUf3M=@protonmail.com>
Feedback-ID: 240981044:user:proton
X-Pm-Message-ID: 880cb0eec2fd51d085d3a4582290a94867e63ce2
X-Mailing-List: cryptsetup@lists.linux.dev
List-Id: <cryptsetup.lists.linux.dev>
List-Post: <mailto:cryptsetup@lists.linux.dev>
List-Help: <mailto:cryptsetup+help@lists.linux.dev>
List-Subscribe: <mailto:cryptsetup+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:cryptsetup+unsubscribe@lists.linux.dev>
List-Owner: <mailto:cryptsetup+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Hi,

Following up on this RFC submitted on December 11 [1].

Could native multi-cipher cascade encryption support be
implemented in LUKS2 and cryptsetup and considered for
upstream inclusion?

I would like to encourage a technical discussion on this
proposal, including potential implementation strategies,
design considerations and the next steps towards integration.

Regards,
CLS Labs

[1] https://lore.kernel.org/cryptsetup/Fv0Y1Q6Dh4lWAK549AW76h8BIQFiCqH8sGXO=
P1iN0agPUMH3LyjXUNnRdw1THNizNz9A-dwVoVdWYCcxCNsv9QCJR5yp429iZxKq4DRn1eY=3D@=
protonmail.com/
