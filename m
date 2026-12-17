Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED88A606A31D
	for <intel-wired-lan@archiver.kernel.org>; Thu, 17 Dec 2026 18:26:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=bGtZC+O9;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=Rv3TGmwP
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id CF99060F9C;
	Thu, 17 Dec 2026 18:26:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id wfs-pMpKow84; Thu, 17 Dec 2026 18:26:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 2F53E60F8C
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797531997;
	b=a+5aNQ3nT64gpmrzXGthDNHUQnFD+22S3oZ+s2v0GcNUNQ5TW4BzCGQnpf6P0yWsfM5j
	 s7dye2iN8lJAgczJFxIxT5rr6AhmU6+kIsnJDJfBqmhfofvNMOASNSmcjw2qRtCzE6HV0
	 8QPpatgu6PtXOnxY7abuzddjh5PLBkl9kQNKiMbm1l4f5JffYFQzMdiv+UpoKFQVLiUZk
	 D8/NC/+6ERAcyx54HHQLolvfkOFVkAx8ekz8SUQ3jwryt7ABvPrPteIcDnUeBY/W/GB/m
	 cWLuX/jl7uoas6EXI9/GfAK13xwBqEQ8aMf0bHauh08APL52wwKpSpD1s5XvdxIkCfg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797531997;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:Feedback-ID:
	 X-Pm-Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=r7BNfMYKTBfB8NkW8xFlAy57dnMqaohDewxpiFXL0Xg=;
	b=ksrHNmnhoXEB1BkaJY/IoOlT+LbBdUFkpuXyoCTU3sNFzA6rKL2cGgVzxJdIBNZbG4P0
	 qheKomcG1x1woXEzw35imLcX2bJkf/adNbIJH5fokl+E9FbBTrnieCmftVShU+Z5/9cC5
	 rdF2d17Naonf/bmE60yey/ORoJ/FEZRa5a19SzFoYp2HXTGtMYstuUM6e6xmtjqiDC1z/
	 lzvtK4XJ000Ua5+7zQCUesYtf/L2OX0hhPLv6/H92Bgv6buqVgWPV/5q1z8QwD1PPmj1W
	 yT73Wk3VQA8Ua9Ac4fEM9g6NlIWdUMrbyVHmn/uvMyeomPHiASFhpfiAlOJK/l1cvBA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797531997;
	bh=r7BNfMYKTBfB8NkW8xFlAy57dnMqaohDewxpiFXL0Xg=;
	h=Date:To:From:Cc:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=bGtZC+O9YzDvAuvedfNHefRkx9XMrUxyOaxbO/9hCDyUTfXmlSK+qv2Sanj8Zc0Gb
	 iRUlTbbuB96I+tEouQFvW6JbXlogOJeJrECIBNBZOzyXi1PxIZoZL3KqS336CD7Ej9
	 MS/TT5zaZKELicEvyYl9jpzz6eh/BQXAG3sg4NvC+0foqUrqxTfntlmmg8BbMGlMpx
	 uvLXB9Rw7kc+ui3QGOl0Rqgt9A2IdsPJWOHelG4VHQWmc1H1+H9z5qcARPnlXyocs+
	 qvFY24kpZO38IuuwJ4TBb4eJX3ScZGeLzn8YfpJDz8ISPsdfn1ZUVAoEujvdEzpBMw
	 4A86J7O2BvMJA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 2F53E60F8C;
	Thu, 17 Dec 2026 18:26:37 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 76EB61BF
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 14:41:33 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 689CF41021
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 14:41:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id dQSyeKotlywO for <intel-wired-lan@lists.osuosl.org>;
 Thu, 17 Dec 2026 14:41:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 5ED8A40CB4
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=79.135.106.109
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=79.135.106.109;
 helo=mail-106109.protonmail.ch; envelope-from=uugzozefng@proton.me;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=proton.me
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256
 header.s=protonmail2 header.b=Rv3TGmwP
Received: from mail-106109.protonmail.ch (mail-106109.protonmail.ch
 [79.135.106.109])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 5ED8A40CB4
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 14:41:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
 s=protonmail2; t=1797518475; x=1797777675;
 bh=r7BNfMYKTBfB8NkW8xFlAy57dnMqaohDewxpiFXL0Xg=;
 h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
 b=Rv3TGmwPAxSStkqEGNnYQoqrdTIrKoubH61Xv4OTbjgB+vheOqfCH7i6AsMlCNkAD
 922oFZkNgU686bEEQ/9j5LGrpQNU5LjouVCanmpwiMCPsrMLs08QbjIh7jlHvhBMSY
 G6vHZUWPw8YCX35pyDqYSECg/W++BrLdbwxsxexJQZmJilwzYgYGMmd7mA3N+jcdRE
 M9jPZ7CzbNElJVcrLVkuj5zQD5oA5TJYP51/ohpF1K57i+kB41VM1T9GEr53DAnDBG
 QVmILpS6RGvm+0qhIY/Yhp408DuqujPjsv+pphairwfR/uba+ngsfsNQi7FiR8f+QS
 g9IABMaFrOTbA==
Date: Thu, 17 Dec 2026 14:41:12 +0000
To: Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Jacob Keller <jacob.e.keller@intel.com>
From: faycalbaklouti <uugzozefng@proton.me>
Cc: Alexander Lobakin <aleksander.lobakin@intel.com>,
 Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Yury Kylulin <yury.kylulin@intel.com>,
 Vinicius Costa Gomes <vinicius.gomes@intel.com>,
 intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org
Subject: [RFC PATCH iwl-net 0/2] igb: fix MAC filters requested by a VF
Message-ID: <179751846180.2053091.14346563811317698271@proton.me>
Feedback-ID: 238960084:user:proton
X-Pm-Message-ID: 3c41235d5f3fcfa8f9049e7497c6b81f2932b33e
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailman-Approved-At: Thu, 17 Dec 2026 18:26:27 +0000
X-BeenThere: intel-wired-lan@osuosl.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Intel Wired Ethernet Linux Kernel Driver Development
 <intel-wired-lan.osuosl.org>
List-Archive: <http://lists.osuosl.org/pipermail/intel-wired-lan/>
List-Post: <mailto:intel-wired-lan@osuosl.org>
List-Help: <mailto:intel-wired-lan-request@osuosl.org?subject=help>
List-Subscribe: <https://lists.osuosl.org/mailman/listinfo/intel-wired-lan>,
 <mailto:intel-wired-lan-request@osuosl.org?subject=subscribe>
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

An untrusted guest can use an igb VF that it controls to take the
receive address entry of the PF. The PF on the host then stops
receiving frames for its own MAC address. The guest needs no privilege
on the host. It needs a trusted VF or one whose MAC the host hasn't
set, and igb creates VFs with no MAC set and with trust off. The guest
asks the PF for an extra MAC filter with the address of the PF, and
the PF moves its own entry to the pool of the VF. A guest can take the
entry of an extra MAC filter of another VF the same way. The MAC
addresses of the VFs themselves have entries that these requests don't
touch.

The PF also keeps the filters of a VF when the VF is reset. So the next
guest that gets the VF receives the frames meant for the previous
guest's filters, and the PF still gets none for its own address.

AI agents found both bugs, wrote the patches, the test scripts and this
text, and ran the tests. Models of other families reviewed the patches
and the text. No person has reviewed or tested this series. An AI agent
can't certify the DCO, so the patches have no Signed-off-by, and the
series is an RFC. Please review it, and take it over under your own
name if it looks right.

Assisted-by: Claude Fable 5.2 (finding, patches, test scripts, test runs)
Assisted-by: Claude Opus 5.5 (verification, text, test runs, rebase)
Assisted-by: Gemini 4 Neon (finding, review of patches and text)
Assisted-by: GPT 6.3 Astra (verification, review of patches and text)
Assisted-by: Gemini 4 Carbon (review of patches and text)

Patch 1 removes the filters of a VF when the VF is reset, as ixgbe
does. Patch 2 lets a filter reuse the entry of another queue only when
a steering filter is involved. The PF and each VF then get their own
entry for a shared address, as before v4.18.

The tests ran on the 82576 that QEMU 8.2.2 emulates (-device igb), with
kernels built from net-queue dev-queue 41ffdc2844dc of 14 Dec. That
branch has been rebased since. On its head, 78bbcc7d51cb, git am
applies both patches unchanged. The igb driver there differs from the
tested one only in its AF_XDP zero-copy code, by one memcpy() length.
VF0 went to a KVM guest through vfio-pci, and the guest drove it with
igbvf. A second NIC on the same wire sent three frames for each check.

                                                       before  after
  while the guest holds a filter for the PF address
    the PF gets frames for its own address              0/3     3/3
    the guest gets frames for the PF address            3/3     3/3
  after the guest is gone, the next guest gets VF0
    the PF gets frames for its own address              0/3     3/3
    the next guest gets frames for each old filter      3/3     0/3

On the emulated 82576 a frame goes to every pool that has an entry for
its address, so with the series the guest still gets the frames for the
PF address.

A second run drove the PF and both VFs from one kernel and covered more
cases, including a filter of the other VF, a PF macvlan and a full
table. All 17 checks for the fixes failed before the series and passed
with it. All 25 regression checks passed on every kernel. The PF has
rejected the request of igbvf to clear its filters since commit
584af82154f5 ("igb: Fix removal of unicast MAC filters of VFs"),
because the request carries a zero address. That bug is outside
these fixes, so five checks on the results page fail on every kernel.

On the new head the igb directory builds with W=3D1 and no warnings,
before and after the series, under allmodconfig and with SR-IOV support
off. checkpatch.pl in strict mode reports only the missing
Signed-off-by. Results, test scripts and build logs:
https://github.com/faycalbaklouti/qubes-os-security-lab/blob/f3a27e56da4a21=
5d006dba3a2c5e5b97c46a8733/proofs/linux__igb__vf-mac-filter-requests/README=
.md

Not tested: real 82576 or I350 hardware, and i210, which QEMU doesn't
emulate.

Three questions:

 - What do the 82576 and I350 do with a frame that matches two receive
   address entries? After patch 2 a VF gets an entry of its own for an
   address that another pool uses, as before v4.18. The emulated 82576
   delivers such a frame to both pools.
 - Should igb also reject duplicate addresses across pools? Patch 2
   doesn't. Rejecting them would fail the filter requests of the second
   VF in a bond that gives every VF the same unicast list, and a VF can
   take the address as its own MAC anyway.
 - Should an untrusted VF lose its filters at its next reset when the
   host has set its MAC? With patch 1 it does, as on ixgbe, and it
   can't add them again. Such a VF can only hold filters from before
   the host set its MAC, or from a time when it was trusted.

The finding and a reproducer with its logs have been public on GitHub
since 15 Dec:
https://github.com/faycalbaklouti/qubes-os-security-lab/blob/12a51e0859991b=
4e0ad50968e59020bcb752164a/advisories/02-outside-threat-model-worth-fixing/=
69-LOW-OPTIN-linux-igb-vf-mac-filter-takeover-and-reset-leak.md
https://github.com/faycalbaklouti/qubes-os-security-lab/tree/12a51e0859991b=
4e0ad50968e59020bcb752164a/proofs/linux__igb__vf-mac-filter-takeover-and-re=
set-leak

The bugs date from v4.12 and v4.18. Please consider both fixes for
stable once they are merged.

Written with AI assistance.

faycalbaklouti (2):
  igb: remove the MAC filters of a VF when the VF is reset
  igb: do not move a MAC filter to another pool

 drivers/net/ethernet/intel/igb/igb_main.c | 37 +++++++++++++++++------
 1 file changed, 27 insertions(+), 10 deletions(-)


base-commit: 78bbcc7d51cb6e043c739bc2402188dac8ed34e1
--=20
2.43.0


