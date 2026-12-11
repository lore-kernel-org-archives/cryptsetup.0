Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.29
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797006370;
	b=JLdYINpJSSgzcLDj0qlNiNW3dN4ED27bEkHn/Tosbrbl5zkU0nOsoVwwDEwltawnrIkn
	 OAvjpFnUaFVQmjVjFNkQvONNks0CqkQKcPS0QMM7mHraRIeNq9Z7ts/IwrUwMIo1pP7VC
	 Ct8NEpDgSWNQ74Wm9nrmYYFMMeDDjq57pt6TT42+qkeUQwhnYFouroIizij7dGtisk/DT
	 ZRR15o6aBYOP+Smly+tqXrEHp8ojA+Oiq6HvJRBd/4/FDOXvZbtHTDA7qW17ixtoOPsHa
	 smJ3XxulFjULn9j0MzPOkMyuHdsybcgM6UDCV8WyXplncPL3LepgT8MvwN8s8P12PHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797006370;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Q7jvDEQ36hy/RrsQ2CS8xhd6E8ilMbvydUHmZFTQsj0=;
	b=yBGfiuA6kBuM+UStLnz+sBJrSYixmQN2cSv71fmDb9CcrELK6NvozefI97u85unX0nPh
	 7WAA8GT6wuYPe+UVs9XvMzb2oDy7sHU48tjpjSdoRmDRyBVigNpKLYUb7VFqKIY0E74yK
	 KqAMcEyy/FuoaA4vcfbsPLbfYPNkuUUsHnl/e4HguBTeEOxQRA4r1B1cKK2M1td2DP/OR
	 PrOm39WcNqWqLOmUYgRLc+ZV62azPQxMyp5t7K+x12VKudg2eatcDPOvVjQaCvjUmuvFa
	 k4wq+TyKgQ3B1TmpgKxFlapfw6i+vu0pkDoy3dLg42kzyLsS9E1xk/aKC7m0Dym+yCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=Ds4kMO6Y;
	arc=none smtp.remote-ip=109.224.244.29
Received: from mail-24429.protonmail.ch (mail-24429.protonmail.ch [109.224.244.29])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0D77606A32E
	for <cryptsetup@lists.linux.dev>; Fri, 11 Dec 2026 16:26:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0D77606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=Ds4kMO6Y
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1797006357; x=1797265557;
	bh=Q7jvDEQ36hy/RrsQ2CS8xhd6E8ilMbvydUHmZFTQsj0=;
	h=Date:To:From:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=Ds4kMO6YdS1WW38iGo4xCJXEK8AbgImwibe6uri1/abprt7lJFCsZ8Eiv6MOm9aYY
	 3QRV2uuGibIxGtKSRsNMZs7dUwtCzB4X0swXi1HAUal6MvGF3BP6UHfj1CwHwKOttg
	 K1xySYAFoe5yVFin4DYt1zQVUuQIgoBB/t5+b3V0eTJDsQS9ExprYB9pq5Ou1s9//C
	 yRQLjJGv91lrUcuTaua6IbIjjssAFBXNj/V70yU9SwBXNn/n2b3862ewK00E4qa/2O
	 OmyHvNIFeLyopy6a7dCGfpird2a9vU1qSA2tfNJGWS4WXxSDKQalptlXwRTo+V7D59
	 /izqWQodnBrrw==
Date: Fri, 11 Dec 2026 16:25:52 +0000
To: "cryptsetup@lists.linux.dev" <cryptsetup@lists.linux.dev>
From: CLS Labs <cls-labs@protonmail.com>
Subject: [RFC] Native Multi-Cipher Cascade Encryption Support in LUKS2 and Cryptsetup
Message-ID: <Fv0Y1Q6Dh4lWAK549AW76h8BIQFiCqH8sGXOP1iN0agPUMH3LyjXUNnRdw1THNizNz9A-dwVoVdWYCcxCNsv9QCJR5yp429iZxKq4DRn1eY=@protonmail.com>
Feedback-ID: 240981044:user:proton
X-Pm-Message-ID: 1c859dba1a2195f1e5d366ce5faff53906408cb5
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

Dear cryptsetup and LUKS2 maintainers,

## 1. Problem statement

It is difficult to justify why a storage encryption infrastructure as widel=
y adopted as LUKS2 still lacks native support for cryptographic cascades.

The ability to select different encryption algorithms is not equivalent to =
cryptographic redundancy. Choosing between AES, Serpent, or Twofish still r=
equires users to rely on the security of a single algorithm for data encryp=
tion.

This limitation is particularly concerning for systems intended to protect =
highly sensitive information over extended periods.

We do not consider it acceptable that users with elevated threat models mus=
t manually construct multilayer encryption architectures to obtain function=
ality that should be manageable through a native, standardized, and auditab=
le mechanism.

## 2. Cryptographic monoculture is a systemic risk

The widespread reliance on AES across communication protocols, storage syst=
ems, backups, and critical infrastructure represents a significant concentr=
ation of cryptographic risk.

We acknowledge AES's security properties, extensive public scrutiny, perfor=
mance, and interoperability. However, none of these characteristics guarant=
ees indefinite resistance against future mathematical, computational, or cr=
yptanalytic advances.

A cryptographic standard must not be treated as a permanent security guaran=
tee.

Security engineering is fundamentally concerned with designing systems capa=
ble of tolerating failures, including failures whose occurrence cannot be a=
ccurately predicted.

Why should storage encryption be excluded from this principle?

## 3. Waiting for a cryptographic break is already too late

Cryptographic agility allows compromised algorithms to be replaced. However=
, it does not address a fundamental problem of encrypted storage: retrospec=
tive exposure.

An adversary can acquire a copy of an encrypted volume, retain it indefinit=
ely, and wait for future advances in cryptanalysis.

If the encryption algorithm subsequently suffers a practical break, re-encr=
ypting the original device will do nothing to protect previously acquired c=
opies.

Historical data cannot be retrieved from an adversary through a software up=
date.

Consequently, a strategy based exclusively on replacing algorithms after vu=
lnerabilities are discovered is insufficient for certain threat models.

Cryptographic redundancy must be available before it becomes necessary.

Waiting for a catastrophic cryptographic failure before designing, implemen=
ting, auditing, and distributing a mitigation is a reactive strategy with i=
rreversible limitations.

## 4. Standardization does not imply universal superiority

The selection of Rijndael as AES reflected a combination of security, perfo=
rmance, efficiency, flexibility, and implementation considerations.

In its October 2000 report on the development of AES, NIST assessed the sec=
urity margin of Rijndael as adequate, while Serpent and Twofish were assess=
ed as having high security margins.

This does not establish that AES is currently insecure or that its alternat=
ives are universally superior. It does, however, demonstrate that selecting=
 a cryptographic standard involves multiple engineering trade-offs.

Not every user needs to maximize performance.

Not every system has identical operational requirements.

Not every dataset requires the same confidentiality lifetime.

Users willing to sacrifice performance in exchange for cryptographic redund=
ancy should be able to do so without manually redesigning their storage inf=
rastructure.

## 5. The current cryptographic landscape requires preventive planning

Advances in quantum computing, artificial intelligence applied to mathemati=
cal research, and cryptanalytic techniques justify continuous reassessment =
of existing cryptographic architectures.

Grover's algorithm demonstrates, at least theoretically, that new computati=
onal paradigms can alter security margins against exhaustive key searches.

We are not claiming that a practical break of AES currently exists or that =
recent advances directly compromise LUKS2 volumes.

Precisely because we cannot predict which algorithms may suffer future vuln=
erabilities, preventive redundancy deserves serious consideration.

Cryptographic uncertainty is an argument for evaluating contingency mechani=
sms, not a justification for indefinitely postponing their development.

## 6. Manually nested LUKS volumes are not an equivalent solution

Although multiple LUKS devices can currently be stacked, this capability is=
 not equivalent to native cryptographic cascade support.

Manual nesting introduces additional complexity involving:

- Multiple headers and metadata structures.
- Management of multiple devices and encryption keys.
- Initramfs integration.
- Operating system installer compatibility.
- Failure recovery.
- Re-encryption and migration.
- Automation.
- Auditing.
- Maintenance.
- Configuration errors.

Directing users toward manually nested LUKS devices does not eliminate thes=
e limitations.

In hardened operating systems, external alternatives may also require modif=
ications to PAM, mandatory access control policies, privileged services, an=
d critical boot procedures.

It is counterproductive for a measure intended to improve cryptographic sec=
urity to introduce additional operational complexity that may undermine oth=
er security properties.

The existence of a manual workaround does not eliminate the need for a nati=
ve implementation.

## 7. Cryptographic cascades have established precedents

VeraCrypt has provided cryptographic cascades for years.

Therefore, we are not requesting an entirely unprecedented construction or =
functionality without practical precedent.

Furthermore, Linux provides multiple cryptographic algorithms and supports =
stacked device-mapper devices.

Although native LUKS2 support would require addressing metadata, key manage=
ment, compatibility, and recovery concerns, an existing technological found=
ation is available for evaluating such an implementation.

The specific technical obstacles preventing this functionality should be id=
entified and discussed.

## 8. Functional requirements

We request native, optional cryptographic cascade support in LUKS2 and cryp=
tsetup, addressing at least the following requirements:

1. Sequential application of two or more encryption algorithms to the same =
data.
2. Explicit selection of algorithms and their order.
3. Cryptographically independent key material for each layer.
4. Unified metadata management.
5. Administration through a single logical unlocking operation.
6. Support for encrypted root filesystems.
7. Initramfs integration.
8. Compatibility with libcryptsetup interfaces.
9. Integration capabilities for operating system installers.
10. Metadata backup and recovery.
11. Evaluation of re-encryption and migration mechanisms.
12. Safe rejection by incompatible implementations.
13. No silent fallback to single-cipher encryption.
14. Rigorous documentation of cryptographic properties and limitations.
15. Preservation of existing default behavior for users who do not explicit=
ly enable cascades.

The implementation must also address the protection of key material stored =
in keyslots.

Applying multiple algorithms to the data would be insufficient if recoverin=
g all cascade keys depended exclusively on a cryptographic construction vul=
nerable to the same failure that the cascade is intended to mitigate.

## 9. Initial architectural proposal

One possible implementation would extend LUKS2 metadata to describe a crypt=
ographic cascade and allow cryptsetup to transparently manage multiple stac=
ked dm-crypt mappings.

Conceptual command-line interface:

    cryptsetup luksFormat --type luks2 \
      --cipher-cascade aes-xts-plain64,twofish-xts-plain64,serpent-xts-plai=
n64 \
      /dev/device

This syntax is illustrative and is not intended to prescribe the final impl=
ementation.

The definitive architecture must be determined through technical and crypto=
graphic review, including key management, sector handling, IV and tweak con=
struction, metadata, recovery operations, and intermediate states during re=
-encryption.

## 10. Performance must not dictate every threat model

We recognize that cryptographic cascades may significantly reduce performan=
ce and increase resource consumption.

However, optional functionality does not impose these costs on users who pr=
ioritize performance.

Performance is an operational requirement. It is not a universally applicab=
le reason to exclude additional security mechanisms.

Users should be able to decide which trade-offs they are willing to accept =
according to their own threat models.

We do not claim that adding algorithms automatically improves security. The=
 construction must be rigorously analyzed, and its security guarantees and =
limitations must be documented.

## 11. Specific questions for the maintainers

We request a technical response to the following questions:

- What specific obstacles prevent native cryptographic cascade support in L=
UKS2?
- Are there fundamental limitations in the current format that cannot be ad=
dressed through metadata extensions?
- Are there limitations in dm-crypt that prevent implementing this function=
ality through stacked mappings?
- Has this possibility previously been evaluated?
- Are there specific cryptographic objections to a properly designed cascad=
e implementation?
- Is there any roadmap for introducing native cryptographic redundancy?
- What requirements would a contribution implementing this functionality ne=
ed to satisfy before being considered for inclusion?

We consider a response based exclusively on performance, the availability o=
f manually nested LUKS volumes, or the current absence of known practical a=
ttacks against AES to be insufficient.

None of these arguments addresses retrospective exposure or the need for cr=
yptographic redundancy under certain threat models.

## 12. Conclusion

We are not requesting the removal of AES.

We are not requesting changes to the default encryption algorithms.

We are not requesting that additional computational costs be imposed on all=
 users.

We are requesting that LUKS2 no longer restrict users to the security of a =
single data encryption algorithm per natively managed volume.

The security of an infrastructure should not depend on the expectation that=
 none of its cryptographic components will ever suffer a failure.

Contingency planning must precede incidents, not begin after them.

We believe native cryptographic cascade support deserves serious technical =
discussion and formal evaluation by the cryptsetup and LUKS2 maintainers.

## References

[1] NIST, Report on the Development of the Advanced Encryption Standard (AE=
S), October 2, 2000, Section 6.1.

https://tsapps.nist.gov/publication/get_pdf.cfm?pub_id=3D151226

[2] LUKS2 On-Disk Format Specification.

https://gitlab.com/cryptsetup/LUKS2-docs

[3] Linux kernel documentation: dm-crypt.

https://docs.kernel.org/admin-guide/device-mapper/dm-crypt.html

[4] VeraCrypt documentation: Encryption Algorithms.

https://veracrypt.io/en/Encryption%20Algorithms.html

Regards,

CLS Labs
