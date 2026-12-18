Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CDDE606A334
	for <intel-wired-lan@archiver.kernel.org>; Fri, 18 Dec 2026 14:41:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=lRYMrvOh;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e5NDlclW
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 7A5A381E9A;
	Fri, 18 Dec 2026 14:41:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id TDCFZR5IpN7D; Fri, 18 Dec 2026 14:41:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 912C481EC2
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797604917;
	b=LRLWivPowRC/3Vm3/q3735PQYBYzKAENAfhCsvKKlTr38tvd+iJDJg33MfEG8hMYZV5h
	 fLuszzm/C9x1mOF7KKi208O2Jvc31T4JAo9Ok/YRDQjLgx1qKtJ+TFSFfYJiYY4lR7Xs/
	 WxLhoRCaNeM7XsiYvoz0JBb9eCK6cwtn7O20ozA5AkvExsi2QUEEffEBPYiJ52Z1XaVqB
	 CEVoOdkHUtjQxc2qvmHSwt+upVP3t4NPRvHphveTnsmXNfxR4TivG54bXyZ1oMNHKlZJX
	 u3bTxPeVHxO+5FnbgaMQzzwkw2goy7TpkoXYmwdjxclNUwHcpNoxxwar0WA74xa9wjw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797604917;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Message-ID:From:Subject:To:Cc:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:MIME-Version:Date:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=GgcfTHlPlpGOgenHNVSHnB7pGkeTPrJc78igeBEs5QY=;
	b=AGBEh8WMGO5KIZi0DY5BcT/TN4R3EgcVpcKs+I6iBV+Dx20Kd253PL3kSERCJdZT0r9S
	 dOJvFUICIwd90E9hOBe6S8DZT29EgIVoSptReFLEZpAr/JmU+GFLIaus02UEYAr5p+sOm
	 iW27UskBqTnx0GhgIhY0Ps6FRVufky/tIlNKO7RuSsgkGl800qG7TH13IWNjPNL6QeSFu
	 OSlciXIkNmBoVeSn8pf6FDfSREl/75xTykb5KbNW0UorNhg2W9GUMv9NrSsg1H9bCoRP4
	 sLsKrfcJa0rOI+Xx44Lg4QFw1A2d6MZoTkriHpbuf+91dIYmeTFXQFPiA384Z6VkkbA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797604917;
	bh=GgcfTHlPlpGOgenHNVSHnB7pGkeTPrJc78igeBEs5QY=;
	h=From:Subject:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=lRYMrvOhMo0LJ+H/DO72oq+saEtIo/jOFIc0YMkASIgwmzFb4ug5A6GlKJlEVEWEe
	 uyRjn4dqUVkCSMZhXYlOylN3hSvGVOaGr36BCweWQNvJ70y20EYp7tHTHxTWae+o5w
	 xCdkK941VebSOQn9AEUG46unQJJ0wL35VFw9/eaW2r2SWIjrMwdnULf1Du1JC71OOK
	 nfSIiLxOweuiOr8tVV0Zt/2H/xgG624tC9+RM0M4gwD5pZquiAKc7sfC956Hsy6MRc
	 RlZRn/2o+dcNzGnRzzSlZMT198Nt2as7OZwToGUB6hrGo9K8f+vcnf9GEcEqJfaAqQ
	 m1rWFDa2lEYIA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 912C481EC2;
	Fri, 18 Dec 2026 14:41:57 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 2E5C5169
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 14:41:55 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 154BC60884
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 14:41:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0dytGB4Qj7CN for <intel-wired-lan@lists.osuosl.org>;
 Fri, 18 Dec 2026 14:41:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 77D41606FF
Authentication-Results: smtp3.osuosl.org; arc=none
 smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org;
 envelope-from=sashiko-bot@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=e5NDlclW
Received: from tor.source.kernel.org (tor.source.kernel.org
 [IPv6:2600:3c04:e001:324:0:1991:8:25])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 77D41606FF
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 14:41:52 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id F210961138;
 Fri, 18 Dec 2026 14:41:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9522D1F000DB;
 Fri, 18 Dec 2026 14:41:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797604911;
 bh=GgcfTHlPlpGOgenHNVSHnB7pGkeTPrJc78igeBEs5QY=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=e5NDlclWnygUMW9wA700PUcE6qATepi0YkM2wGfEcerQqOBy/gbm0e1Ps0t5DlYYF
 uUdG++5M4icXoGOuyx1U0fUwTwsImzhbQABN5GL7E1JEBE1ziKlzEZ0SQuSNeuJRba
 mK4uqC+DD5G8ZMe4WhmmUtmWEcMAxpeGC8iRsKuZpxBu94KHkexbwcynjZyVFsnGb/
 LGVqLjCKtIemxwjyTmH/1E3uO5jxaj5abAt8MNYrzHGR2YH5X3pYvbgpG+z5m3xq/v
 U0R/jR4rxVblEhDYg5O1FEHnmnZTSyMngqf5bPnIqrmVCGOly7Q0MhnxWJ3VD1htIe
 onoatPx/NU4/w==
Message-ID: <sashiko-outbox-277952@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH iwl-net 2/2] igb: do not move a MAC filter to
 another pool
To: faycalbaklouti <uugzozefng@proton.me>
Cc: intel-wired-lan@lists.osuosl.org
In-Reply-To: <179751846181.2053091.15861979562084096395@proton.me>
References: <179751846180.2053091.14346563811317698271@proton.me>
 <179751846181.2053091.15861979562084096395@proton.me>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 14:41:51 +0000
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
Reply-To: sashiko-reviews@lists.linux.dev
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] igb: missing mandatory Signed-off-by trailer in commit message
--

commit 35013ace30a23ce1bfc8abf2fc0015887e9cf5b9
Author: faycalbaklouti <uugzozefng@proton.me>

> igb: do not move a MAC filter to another pool
>
> A VF can take the receive address entry of another pool by asking for
> a MAC filter with the same address. With the MAC address of the PF,
> which is always in entry 0, the PF stops receiving frames for its own
> address, and the VF gets them. A VF can move the entry of a PF macvlan
> address or of another VF's filter the same way. When the PF adds the
> address of a VF filter to its unicast list, the entry can move from the
> VF to the PF.
>
> igb_add_mac_filter_flags() takes the first entry that is free or that
> holds the same address, and writes the new queue into it. It has
> reused an entry with the same address since commit 872f923c5b38 ("igb:
> Allow filters to be added for the local MAC address"). This lets a
> steering filter change the queue of an existing entry. The same
> function also adds the filters of the PF and the VFs, and for those the
> queue is the pool.
>
> Reuse an entry of another queue only when the entry or the new filter
> is a steering filter. Each pool then gets its own entry for an address
> that another pool uses, as before that commit. When no entry is free,
> the request fails with -ENOSPC, as for any new address. Steering
> filters exist only on i210, which has no VFs. Without VFs, all other
> filters use the queue of the PF, so the new condition never applies
> there.
>
> The PF still lets a trusted VF, or one whose MAC the host hasn't set,
> request a filter for any valid unicast address, as such a VF may choose
> its own MAC. I don't know which pools a real 82576 or I350 delivers
> such a frame to. The emulated 82576 delivers it to every pool that has
> an entry for the address.
>
> An AI code review found this. AI tools wrote this patch, the test
> scripts and this message, and ran the tests. The tests confirmed the
> bug on an unmodified kernel, without error injection, on the 82576 that
> QEMU 8.2.2 emulates (-device igb). A VF asked for a filter with the
> address of the PF, once from the kernel that drives the PF and once
> from a KVM guest that got the VF through vfio-pci. Receive address
> register 0 then pointed to the pool of the VF, and the PF got none of
> three frames sent to its address. With this patch the same test found
> register 0 unchanged, and the PF got all three. For a PF macvlan
> address, a filter of the other VF and a VF filter whose address the PF
> added, the test checked that the first owner kept its entry and its
> frames. It also covered the PF removing such an address again, a reset
> of the requesting VF and a request made while all registers were in
> use. No kernel selftest was run, because none covers igb SR-IOV. Not
> tested on real hardware, and not on i210, which QEMU doesn't emulate.
>
> Fixes: 872f923c5b38 ("igb: Allow filters to be added for the local MAC ad=
dress")

[Severity: High]
This commit is missing a Signed-off-by: trailer. Every Linux kernel patch
requires a Signed-off-by: line from a human contributor certifying the
Developer Certificate of Origin before it can be merged.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179751846180.205309=
1.14346563811317698271@proton.me?part=3D2
