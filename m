Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=23.83.223.166
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797218576;
	b=GA2Jm0KcWiAeak5X6QK5kGXJkX5qQ3GkOc3M0StGaNgk7gPiAv92NeQYIAikaP+FM1FA
	 JaGMeP+WdAdUF/G3wqhAznXcYvF3b4Gh6CnytJyeLI5TJ7xO8ff9MYQlVsxvF/5KgpXgI
	 2vNe3o4t6oeLpbQXGSX9mZhMbgAEGtuwYDdPX4+kbWgWFOmpUmTf5MTurFO+zu5/h2jru
	 Efn0ZV+h/TYQYJktmtM1q16smO2wCFGCrgGKAjDdw/zNcw7JpweUxXT2I09WflAaXwA3t
	 IzEqDROapVa/Vzpdxyf9WVPpczRAHQIjcICyfzU2U9ktHBDDNeslWNnwyOqSHJnjHng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797218576;
	h=DMARC-Filter:X-Sender-Id:Received:Received:X-Sender-Id:X-MC-Relay:
	 X-MailChannels-SenderId:X-MailChannels-Auth-Id:X-Cooperative-Towering:
	 X-MC-Loop-Signature:X-MC-Ingress-Time:Received:Received:Message-ID:
	 Subject:From:To:Date:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:User-Agent:MIME-Version:X-AuthUser;
	bh=qmd5RKNtWXA1ibzutv/NVN9DcAe71wWN1syUPDuCZf4=;
	b=kOP/Jt/rzuKdXNfCSlZ9njlAg2FkrCjqP7lm6NSgv+kZq0y1/0kypgss4cMjLKA2aR/P
	 0hlNdMGnlwaue1lfYwB5otLn48p4S8YfeRHyVV1BMwI5E4Bxwhrs/w/A6A0A10pgVyi2y
	 OCFIbwgL6EH3iQDYF4R5IowuuLtsEeuxLU+FHGGQP0QHmBqL4jtdw++7rSEyLdHS4Dyei
	 LkUvGHzJHFK3VlIdkoJt7m4mJmMoOh6GYA4OY95/ZZZj3VRKaCzDmciDwKsPVS4NqV7qD
	 tEGNOTSN1/yvTZQKU9idN3GV/OIN8lBQBICIuTcYiGWSzYfLGR6sM0Nlc/iGtR6WaLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=scientia.org;
	spf=pass smtp.mailfrom=scientia.org;
	arc=none smtp.remote-ip=23.83.223.166
Received: from silver.cherry.relay.mailchannels.net (silver.cherry.relay.mailchannels.net [23.83.223.166])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A4AE606A31D
	for <cryptsetup@lists.linux.dev>; Mon, 14 Dec 2026 03:22:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A4AE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=scientia.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=scientia.org
X-Sender-Id: instrampxe0y3a|x-authuser|calestyo@scientia.org
Received: from relay.mailchannels.net (localhost [127.0.0.1])
	by relay.mailchannels.net (Postfix) with ESMTP id 76F3161537
	for <cryptsetup@lists.linux.dev>; Mon, 14 Dec 2026 03:22:49 +0000 (UTC)
Received: from cpanel-007-fra.hostingww.com (trex-green-0.trex.outbound.svc.cluster.local [100.100.14.159])
	(Authenticated sender: instrampxe0y3a)
	by relay.mailchannels.net (Postfix) with ESMTPA id EA82D61697
	for <cryptsetup@lists.linux.dev>; Mon, 14 Dec 2026 03:22:48 +0000 (UTC)
X-Sender-Id: instrampxe0y3a|x-authuser|calestyo@scientia.org
X-MC-Relay: Neutral
X-MailChannels-SenderId: instrampxe0y3a|x-authuser|calestyo@scientia.org
X-MailChannels-Auth-Id: instrampxe0y3a
X-Cooperative-Towering: 3db43d2348482567_1797218569357_459405209
X-MC-Loop-Signature: 1797218569357:1242267578
X-MC-Ingress-Time: 1797218569357
Received: from cpanel-007-fra.hostingww.com (cpanel-007-fra.hostingww.com
 [3.69.87.180])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384)
	by 100.100.14.159 (trex/8.0.2);
	Mon, 14 Dec 2026 03:22:49 +0000
Received: from p5b0ed828.dip0.t-ipconnect.de ([91.14.216.40]:60374 helo=heisenberg.fritz.box)
	by cpanel-007-fra.hostingww.com with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.2)
	(envelope-from <calestyo@scientia.org>)
	id 1xcweF-0000000BI1w-38Nn
	for cryptsetup@lists.linux.dev;
	Mon, 14 Dec 2026 03:22:47 +0000
Message-ID: <e59c4a004dfdd766eab6770ed89e5a0704d8a291.camel@scientia.org>
Subject: Re: cryptsetup 2.8.9
From: Christoph Anton Mitterer <calestyo@scientia.org>
To: cryptsetup@lists.linux.dev
Date: Mon, 14 Dec 2026 04:22:46 +0100
In-Reply-To: <5af6c832-917a-466f-ba5f-4dffd7b0036d@gmail.com>
References: <e920e6b4-c1a0-4e38-8099-739d6dcd1621@gmail.com>
	 <9bdaa2de95cd36bf0203d812273b5f9f1ecd47eb.camel@scientia.org>
	 <5af6c832-917a-466f-ba5f-4dffd7b0036d@gmail.com>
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

Hey :-)

Thanks for your reply.


On Mon, 2026-12-07 at 11:28 +0100, Milan Broz wrote:
> Write access is not enough, in addition to modifying metadata,
> you need to emulate SED ioctls (including emulating OPAL Discovery0
> reply
> to enable it etc). Or patch a disk firmware to store received data.

Well that is clear. And while it=E2=80=99s probably not anything the funny
colleague next door may be capable of pulling of, it=E2=80=99s easier to
imagine that triple-letter-agencies might have such plug-in-between
hardware already in their repertoire.

Of course one can always say that, if not that, they'd have other
means... but then we can also just surrender against the form of
surveillance/intrusion.

Is 2.9.0 with enforcing the fix planned any time soon?


> Yes, but in the common scenario it means physical access

But isn't the physical access scenario one if not the major thread why
we're all doing our disk encryption?

I mean we all kinda hope that NSA/GQHC/etc. are still true gentlemen
and don't just exploit one of the countless AI found bugs in Firefox
and friends but would rather go the honourable old way. ;-)

But more seriously, some people (journalists, dissidents in countries
where having a different opinion might give one free though bad meals
and long term housing) may use mostly offline devices and do the FDE
things just so they can't be as easily attacked when the device is shut
down.


> The problem is with "cloud" systems, where you do not trust
> hypervisor.
> FDE was never designed for this use case, we made it only worse
> here...

That I fully agree... as one anyway cannot really trust the hardware.


>=20
> This is not the last release fixing bugs found by AI models.

I see. Anything particular worrying that the community has to
anticipate?


> I am not fan of holding fixes in embargo for a long time (with the
> exception
> of very serious issues where it needs coordination).
> So we tried to do our best here. With extremely limited resources we
> have.

It goes anyway without saying that your many years of maintenance of
cryptsetup are highly appreciated.


> I tried to explain issues in my own words in Release Notes,
> rephrasing
> long (and scary) AI descriptions. But you can see original reports,
> (without reproducers) and assess them yourself.

Doesn't necessarily mean I'd really understand them considerably
better. O:-)

I guess my main point/question was the one below:

> > Should one perform any steps now? Like re-encrypting with fresh
> > keys?
> > Or manually wiping some areas? Or anything else?

With which I basically meant: could any plaintext or even key material
have been leaked (in plain text) on the storage... like accidentally
writing the volume key unencrypted to some place in the LUKS header or
so.

Or any case where something else that would have terribly broken the
security (like generating weak keys)... would mandate to re-encrypt.

And I'd interpret your answer:

> If you use SED OPAL, update metadata with repair command.
> And obviously upgrade to recent stable release.
> I do not think there is need to do anything else, in general.

That none like the above isn't the case, right?


> It depends. I think AF split still helps here.

But for these cases, would you know which data might have been leaked
in the past that is now wiped?

As far as I understand your changelog its only:
- lain text data from *before* creating the LUKS on that device, i.e.
  the old data before overwriting it.
  Which I'd judge as: If anyone had put sensitive data on the device in
  plaintext first, well own fault. ;-)

  Or did you mean something else by "stale plaintext data"?
- "Wipe temporary reencryption LUKS header files before removal"
  While it's not clear to me which data would have been left over there
  (that is now wiped)... I'd assume it only happened if on actually
  used `cryptsetup reencrypt`, thus one would be safe anyway, if not.

> Discard should work too, just it could take some time.

Assuming one can trust the HW. And on rotating drives with relocated
sectors it may get even trickier to actually wipe data (except by
dragon fire or casting it into mount doom).




> > Last but not least=E2=80=A6 I was merely wondering, don't all the meta-=
data
> > related issues indicate that, cryptsetup should rather never use
> > any
> > non-signed meta-data at all?
>=20
> Yes. It would need new version of LUKS metadata.
> I hope one day we can do it.

Is there still anything critical left in unsigned metadata? Or could
one perhaps add like a option, to simply ignore any of that, if not
needed for the "main" use-cases?


Thanks,
Chris.
