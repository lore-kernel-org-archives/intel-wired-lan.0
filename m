Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CF2E606A31A
	for <intel-wired-lan@archiver.kernel.org>; Wed, 23 Dec 2026 02:57:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=YNNwUeKt;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=myJttWAb
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 2530860608;
	Wed, 23 Dec 2026 02:57:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2Duwohv2Vbmd; Wed, 23 Dec 2026 02:57:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 577D0606A8
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797994670;
	b=V6PlHlTk3AIfm5Q2Xp3V7XikQZ/plM3MP6EtBhEJlyZ7ZjzGbZg0GvKMIXHIYQ1CwAGq
	 i1zka1sZ+WI0NfZuoLeY2dYIiMTYflzPXDo3oevujIeLRz9DXVCJNQfFLxO2rTdf1+gMb
	 HEvONHTTioQZR+55B3nuXeMRePYjHNZR8BE8vIpuRz86h6CMLYgbBXYHS/HzEbNPgTsnF
	 xbRqgOSl75VdG/URfYjHb8fsVZOyd4m+Y11il2PTMDjtqACh1rHFtGXRqdgSZuqff4+4M
	 VfEcZg181l8GDlc0k49vA9aFfzmpvd3C2y3oOxrGPJ54wlzVTM1nHrqM4KLkezaiNLg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797994670;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Message-ID:From:Subject:To:Cc:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:MIME-Version:Date:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=MEbtKH2iXSqvMjGqCcdxWRRolsHjX4V1vcymlaJWAz4=;
	b=jURgH9H4L/qZH95ZUFmJCQ0TR7lRpLRpOKlfdRuQdThGg8cQF2J7Ko9PtBfE4+sPsyrC
	 d+9tGmq/SG/pDDYboQ/fe3pGKXvDQMoIVjzEGAUf0bCvMG/a6rDIMgPuJSLoLFR5T4e+A
	 D2Q7y2NDL8+As8MuWbpEgiVBQy4PkWsUmwah7UJ3bOTolYdf3jRQ9dduSa7NFrFbFpn1b
	 tLMFvnZmXJyDaTXnNlQ59Jr2FHQLPmrc+9d3/KmXtJtlEeS5XdkTvtMlhjnC7xCf4Piee
	 1MqWxIHzT8q3MP6HlmX3P58Qw99f1CRN0n353hNL1VwxGblarkc0t4VyQILOmzlRjYw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797994670;
	bh=MEbtKH2iXSqvMjGqCcdxWRRolsHjX4V1vcymlaJWAz4=;
	h=From:Subject:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=YNNwUeKtcGLgzuNtBrCa+xUffvo02fqIcLJL8bv3OF1Nk2ecFuyk0xl+1kXBNJhMT
	 fBvnDQEcBYdan4CLT6WT14Vwzo3LLat0Sn+H3hKAH4r+2UE40puJQQJlkPw+HCEv/C
	 RZ9XTzq9aKIwNNliwrxuPccbUqBJ6acUFI5gbGCfn9PwVQffzO/LnqOOe0D61jXrv4
	 Bq7CHF8cgvRQ9ad5KnC3diycxvsfoMIXqLSAdc+cjbwbbQIyiDkfH8uV+fi27e1uLg
	 l91/Rz7eK4sP96CH9awiG0SdK413aWDMoHWoNJWketYv+cTbdNv/oss9ZF5TpuXP1D
	 QcLwS4DaeEcLQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 577D0606A8;
	Wed, 23 Dec 2026 02:57:50 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id BE69935E
 for <intel-wired-lan@lists.osuosl.org>; Wed, 23 Dec 2026 02:57:49 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id A757F40742
 for <intel-wired-lan@lists.osuosl.org>; Wed, 23 Dec 2026 02:57:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id iaxpxn0OxjwR for <intel-wired-lan@lists.osuosl.org>;
 Wed, 23 Dec 2026 02:57:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org B6C3E4072E
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=172.234.252.31
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.234.252.31;
 helo=sea.source.kernel.org; envelope-from=sashiko-bot@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=myJttWAb
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by smtp4.osuosl.org (Postfix) with ESMTPS id B6C3E4072E
 for <intel-wired-lan@lists.osuosl.org>; Wed, 23 Dec 2026 02:57:48 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id BE22944704;
 Wed, 23 Dec 2026 02:57:47 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8E8861F000D9;
 Wed, 23 Dec 2026 02:57:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797994667;
 bh=MEbtKH2iXSqvMjGqCcdxWRRolsHjX4V1vcymlaJWAz4=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=myJttWAbLXNIBDReAq4U/gbf5VxxuCGyjbPPDJLohMmoNFJcCuKaUcParzsC0o0ok
 1PCXhoKw5wAXlVcnM0NCZGt2hE6eYGZX6dJ1lRDdgkm5mXwGWUS8sA5PpUJAbXfbJd
 4wKx8RBohnjJkGIRGkNeCk2vNLqn6L9OElkmesigy2q/N+pGEaQ5l5DWSmQ62g9Zhu
 ktuDaLb8D8XM+U6OlE/uXjcD3bTaQgz80DzBJmJSe7S/KrEaRiId08ieg13PHmRwIR
 Rfi4KLK3nLcpXsWjt2rTNt57EgfUYLmDDSt68F47VNVekQ/I9meIvRP4Bk9KHLZPRg
 d1wsvc8wfoQEQ==
Message-ID: <sashiko-outbox-285310@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v2] ice: remove unused smp_mb__before_atomic()
 in ice_is_arfs_using_perfect_flow()
To: "Yang Wang" <wangyang25@otcaix.iscas.ac.cn>
Cc: intel-wired-lan@lists.osuosl.org
In-Reply-To: <179790806011.1290947.15861643170537249683@otcaix.iscas.ac.cn>
References: <179782992657.3852368.11740766563124460143@otcaix.iscas.ac.cn>
 <sashiko-outbox-281782@kernel.org>
 <179790806011.1290947.15861643170537249683@otcaix.iscas.ac.cn>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 02:57:47 +0000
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
X-Spam-Status: No, score=-7.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ice: commit message inverts smp_mb__before_atomic() architecture
  semantics
--

commit 6d1f83af66721c62fbfa337fbf08e60dbcabe99f
Author: Yang Wang <wangyang25@otcaix.iscas.ac.cn>

ice: remove unused smp_mb__before_atomic() in ice_is_arfs_using_perfect_flo=
w()

This commit removes the smp_mb__before_atomic() barrier and its comment
from ice_is_arfs_using_perfect_flow().

> Because atomic_read() is not an atomic RMW operation, the existing
> smp_mb__before_atomic() is a no-op on weakly ordered architectures, and
> replacing it with smp_rmb() would add an unpaired hardware barrier.

[Severity: Low]
Does this invert how smp_mb__before_atomic() expands across architectures?

In include/asm-generic/barrier.h, __smp_mb__before_atomic() defaults to
__smp_mb(), so weakly ordered architectures (arm64, arm, powerpc, riscv)
emit a full hardware barrier.  It is x86 and other strongly ordered
architectures that define it as a no-op or compiler barrier.

Before atomic_read(), smp_mb__before_atomic() was already emitting an
unpaired full barrier on weakly ordered architectures, so removing it
drops that barrier rather than avoiding adding one over a no-op.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179790806011.129094=
7.15861643170537249683@otcaix.iscas.ac.cn?part=3D1
