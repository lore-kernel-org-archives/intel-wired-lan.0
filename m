Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B928606A31F
	for <intel-wired-lan@archiver.kernel.org>; Fri,  1 Jan 2027 05:44:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=pbFbgypl;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HvHUeMYA
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 5080660877;
	Fri,  1 Jan 2027 05:44:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id FFBHEXgbbZ55; Fri,  1 Jan 2027 05:44:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 76975608B1
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798782287;
	b=I+kGDMioO7EuGALvfrNm5wocVV4znoFZAGii5zSvfqIBMVFI9r5ayT3RlE92s6I/YlBY
	 /CYQBMLoh1lR8WFfXz2auRpAQohFb2ti0AiYRvfBTPVSUQAYxpfnPaG+/EUf05G8GfLK2
	 QzcFLpTyojRpZ/lpFLOMGmfDfkqJ+nyMRT4d+1IgqZZo9YEcENjKndKCBpbrH+eo7f9PJ
	 Pr+9gyEKGlr+RBghre1RYL33M65nK66rajOj3EC/X/g/eh2HQTPEym4lfMjZBg3bzPOoz
	 yn4tYYL8QIeBVc/WBxoCgTNMbz4jELKXyzmfxZczuCEcb2VdKC8W0Zk23V29gbItNpw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798782287;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Message-ID:From:Subject:To:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:MIME-Version:Date:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=EMpFa11anbJdOdyPzLREQsr9YAFtgm2NKr5xC7PA49I=;
	b=lrvvBZPnCo3B1hfCKjLtxbPVZXSMNEjX2JI/l2YfxgwC1VW3dlcvHIk9Tz6NAKgbuKUl
	 Sm0klwaPdlbuVMw/lqZyMBdV6dDJJdBdE/z2JhRtW3S4Fs9+cdxn30Xa8LlKWthriapw+
	 DROVNONDpEPz5aZjSEAIsESlRpr7OF1n+G+9x7NSPzELMZTIBHkuR3RJZoZuhNFQOXS+j
	 n1Gqkc41Wcfahn0O5RJ7fkcnlTYb1F6KFJ0n7oDlXCg+UuBeYdiS+aUMjq2PzEHbUnjFD
	 nRkQEiTwasihdAtCsgbAIoUE07qMM3LQtbQnzyNVMXxAHrLD2t6GUXeNDE05dhSEucA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1798782287;
	bh=EMpFa11anbJdOdyPzLREQsr9YAFtgm2NKr5xC7PA49I=;
	h=From:Subject:To:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=pbFbgyplpwLZu/jUi1udoUpv4JUNhH4W+z6btNQOjmeEj4nfwT70xyCJEUcZTjGjp
	 XjMcU+Ynrb6oXBwZb6ddUlM/Idc9JvvWnCGdVZj7qJh9MzqX9SWzhGpIzAOwIgSm4n
	 yvD8xwDS9Kve2kS/h1NAJEkxxryv/dQDD8nYEGULHMWcjcP/K3DAI1iRMttDFDNZG5
	 xdQHPFShJu9yl3TgoNYAVg3wDScds1mjJwU/iKgkiMhlAGmYxPhXl1N/os07HX73N4
	 tDemhd1s90nsUDoDFr/JhMA/aXbanrn25AGiR6I4LSlNi3kPmLhosh6LR3M2GlBz0l
	 +EoHPifWYGv1w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 76975608B1;
	Fri,  1 Jan 2027 05:44:47 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id BAE76106
 for <intel-wired-lan@lists.osuosl.org>; Fri,  1 Jan 2027 05:06:46 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id A08B7400E2
 for <intel-wired-lan@lists.osuosl.org>; Fri,  1 Jan 2027 05:06:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id YDT-vRY3F13d for <intel-wired-lan@lists.osuosl.org>;
 Fri,  1 Jan 2027 05:06:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org A09774007C
Authentication-Results: smtp2.osuosl.org; arc=none
 smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org;
 envelope-from=sashiko-bot@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=HvHUeMYA
Received: from tor.source.kernel.org (tor.source.kernel.org
 [IPv6:2600:3c04:e001:324:0:1991:8:25])
 by smtp2.osuosl.org (Postfix) with ESMTPS id A09774007C
 for <intel-wired-lan@lists.osuosl.org>; Fri,  1 Jan 2027 05:06:45 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 79BCB600E3;
 Fri,  1 Jan 2027 05:06:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1E0F81F000C4;
 Fri,  1 Jan 2027 05:06:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798780003;
 bh=EMpFa11anbJdOdyPzLREQsr9YAFtgm2NKr5xC7PA49I=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=HvHUeMYADj1UPLrptp8L4hYmT7D4z+GuyDXSxENkHx9byz9nud0yBOWgGVU+jvh3i
 k67BNkFKFmwlWE/MuvC0uyUt9czkEXgYf0WovBQSrtFFx87/rmqNhXMqwHVe7tKFwn
 vfteC/LrJawG5oN39V6HdmOOynRJLThpnynqXyaMmw4CWMuzkXFKyXawvCF3qw2YRm
 KfCZq/g6XVBxQ1PVLm2Sig7yRzK5bPCWuIgbJZEpzNjBJTaz1Mga6r7JBvp1olKzj9
 3dFHbVOUvKrkEL9ADj7cBcxoRsGFTusCI/hZcmvjugpy6raDMS3WhEaGISfPjlSnHm
 JPDu4w9W5DVXw==
Message-ID: <sashiko-outbox-294507@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v2] ixgbe: match redirect targets by net_device
 identity
To: "Jaeyeong Lee" <lee@jaeyeong.cc>, intel-wired-lan@lists.osuosl.org
In-Reply-To: <20261231.bug110.v2.signoff.5944b21b86de798d@jaeyeong.cc>
References: <20261227.bug110.abb9718387bc16c1@jaeyeong.cc>
 <20261231.bug110.v2.signoff.5944b21b86de798d@jaeyeong.cc>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 01 Jan 2027 05:06:42 +0000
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ixgbe: commit message omits netdev bug validation and HW testing
  info
--

commit 6ef4dad20dea477005c324f4cc95cc6b3d60c5dc
Author: Jaeyeong Lee <lee@jaeyeong.cc>

> ixgbe: match redirect targets by net_device identity
>
> parse_tc_actions() obtains the redirect target net_device, but passes
> only its ifindex to handle_redirect_action(). The latter compares that
> number with the driver's VF devices and offloaded macvlan devices.
>
> A VF moved to another network namespace can have the same ifindex as
> an unrelated redirect target. The comparison can then select that VF's
> hardware queue for traffic intended for the target device.
>
> Pass the target net_device through the lookup and compare device
> pointers in both the VF and macvlan paths. This also avoids dereferencing
> a NULL driver-data pointer when a VF has no bound driver. The pointer
> is used only during the existing action lookup and is not retained.
>
> This issue was found with static analysis.
>
> Fixes: 947f8a455232 ("ixgbe: Add support for redirect action to cls_u32 o=
ffloads")
> Signed-off-by: Jaeyeong Lee <lee@jaeyeong.cc>

[Severity: Low]
As reported by netdev-bot+sinfo@kernel.org on v1 [1], this commit message
is missing information required for netdev bug fixes by
Documentation/process/maintainer-netdev.rst.

It mentions only that the issue was found with static analysis, without
stating whether it was actually triggered or is only theoretical, and
without stating how the fix was tested (including the hardware used, or
that it was not tested on real hardware).

[1] https://lore.kernel.org/r/179835665205.3287.6209739696115019195@kernel.=
org

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231.bug110.v2.=
signoff.5944b21b86de798d@jaeyeong.cc?part=3D1
