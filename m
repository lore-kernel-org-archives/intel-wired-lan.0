Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B684F606A330
	for <intel-wired-lan@archiver.kernel.org>; Mon,  7 Dec 2026 20:58:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=07w7YfjO;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n0pY/YO/
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 8FE6080C46;
	Mon,  7 Dec 2026 20:58:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id g2cRmN9JZTts; Mon,  7 Dec 2026 20:58:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org BAB8B80C64
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796677114;
	b=EjhPqXgZEg0AojHI2MB9N4LjjJ1XGCu83MZ7aqMHPl44laQQURsVYNBVrFYlGgwmcwHJ
	 wtLhBpsnjYc1Y6vXenQnRal4qQ5DzarpPemEwR3emolZBUIbFAkckBv9oXBkMIEZneQIB
	 wbvRC9tFmlSV2+8ukpojtfbF76T0BhKOCkUpZa+iiHxC2qZeqDpf6qwXKBhcDljEaXugA
	 HY+vddjdkrl5QM/lVnhjisGCM2+TtMtN22sZ3rrMduU1QPxPwj7ZoJX165INKPGrgDmTK
	 jQxP4OeOEqMoPo+gv8FU7xa41PEZGmpQCizSGImDiUAcCl9YXxdxtSllAcnGdHEYPuA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796677114;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Message-ID:From:Subject:To:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:Date:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=OWEoaoTien6XYqQ65qUAtKbBWWCvHimmI2VcoHsbqLc=;
	b=AtuKC7aodACmwU4nc9wCR+YFf5bXw8jkTy5bEyqXvqcF/a7CuIGMdegHi1nwGJiBFyZA
	 6EsJL8e+VLBhtKY3832PP3vKlN35G0/7+C+4z/pzwhGxrDJLW1b5/VJA9kwBIeMYpGR2j
	 ZhdHpMuKgcTXMX4Sswwf0l7WkQzFSggxujKwjmz1QzNHDN9FR6O6r4892zfQS7nUHbpb/
	 FQxcUj1YkbWG86qvHx+kB2eynK8bTRv098+RD7zR3tqrPsCgEi5AevDciUs+oKBR1oJym
	 +hi/1zF5w0RAs3E+n4h3Buy1HtGF/ANy3pjlSaAvA47XJyCvFNqfj2f3UNOQviWUKZw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="n0pY/YO/";
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796677114;
	bh=OWEoaoTien6XYqQ65qUAtKbBWWCvHimmI2VcoHsbqLc=;
	h=From:Subject:To:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=07w7YfjO7VxKBU5xRkCMUMq4WIYgiFcGUKnfiYln3P8kMejWRamsTSlorBsvHVeLQ
	 cQVxGoiGQUB7Lw8GL8UfL1MM+F+AgevtC7F+h2ldv0rEPMWkd5KxTlqTh6E0+f7l9E
	 2KXhzNt73LJTFJUr5gSuniiqRsyVULe/s1eED9cbxzweTt2cFcL8rq777CuSlI8Gei
	 Ti7odT0CD43F736uBX2NpYZc4SSNMyeSCAKPEy1JYc8gATKMLoX7DHP0uVQ0W3B76N
	 JJ8PAlOCo10YSnF/HL5U5LdynXvN66ptTfMSIwkX7yP7Gfytb65ZmBPnOgCJ7HKFXn
	 j70Zkjs2KyROw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id BAB8B80C64;
	Mon,  7 Dec 2026 20:58:34 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id A45832FF
 for <intel-wired-lan@lists.osuosl.org>; Mon,  7 Dec 2026 20:58:33 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 8A61780C64
 for <intel-wired-lan@lists.osuosl.org>; Mon,  7 Dec 2026 20:58:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id TnkwGcza5bC3 for <intel-wired-lan@lists.osuosl.org>;
 Mon,  7 Dec 2026 20:58:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org ADAC580C46
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=172.105.4.254
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.105.4.254;
 helo=tor.source.kernel.org; envelope-from=sashiko-bot@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=n0pY/YO/
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by smtp1.osuosl.org (Postfix) with ESMTPS id ADAC580C46
 for <intel-wired-lan@lists.osuosl.org>; Mon,  7 Dec 2026 20:58:32 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 81AF86245D;
 Mon,  7 Dec 2026 20:58:30 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 275C81F00A07;
 Mon,  7 Dec 2026 20:58:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796677110;
 bh=OWEoaoTien6XYqQ65qUAtKbBWWCvHimmI2VcoHsbqLc=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=n0pY/YO/0aRYCnHOleJlJ0T1SLd/kBWdlUZvAK7ZJO0j+VhXXvgRJ5sap1G0qWUA7
 UxeLcIvi+DSuFA0GomFBrtW935MqQJXBJlTP+XFZOyp8NyX2XM8m4IiJnMZlQScTNH
 rRB6VOCXGsPQQ2XSTIT8zZuyNT5kdVQcIOYNf5BaprbooKN+zyzEtScyX/ZSztXr+x
 in3ynZg8C0KhFjk6bVMZhNydkjOD4BIYGZcp3US7JP/lzn8IPSYys93KM8PPJStlDr
 EYt8AG99DwAswid4upBShh/xx8ycOkFHXkkcy6y2LN2EvI3Ln3HkHicrf/HhY3Oalq
 HMR+1PAmY4egA==
Message-ID: <sashiko-outbox-255088@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [[PATCH iwl-net 2/2] idpf: remove hardcoded max queue limits
To: "Joshua Hay" <joshua.a.hay@intel.com>, intel-wired-lan@lists.osuosl.org
In-Reply-To: <20261207194411.262917-3-joshua.a.hay@intel.com>
References: <20261207194411.262917-1-joshua.a.hay@intel.com>
 <20261207194411.262917-3-joshua.a.hay@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 20:58:29 +0000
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] idpf: cacheline false sharing in struct idpf_txq_group array
--

commit 7dfc2187e141f1d48416d9f11b016fe7684fd2b7
Author: Joshua Hay <joshua.a.hay@intel.com>

idpf: remove hardcoded max queue limits

This commit replaces the hardcoded 256-queue limit with the maximum queue
counts learned from the control plane and dynamically allocates the queue
pointer arrays in struct idpf_txq_group and struct idpf_rxq_group.

> diff --git a/drivers/net/ethernet/intel/idpf/idpf_txrx.h b/drivers/net/et=
hernet/intel/idpf/idpf_txrx.h
> index ac243a62d8d84..91ea1edad8fb8 100644
> --- a/drivers/net/ethernet/intel/idpf/idpf_txrx.h
> +++ b/drivers/net/ethernet/intel/idpf/idpf_txrx.h

[ ... ]

> @@ -976,7 +973,7 @@ struct idpf_txq_group {
>  	struct idpf_vport *vport;
> =20
>  	u16 num_txq;
> -	struct idpf_tx_queue *txqs[IDPF_LARGE_MAX_Q];
> +	struct idpf_tx_queue **txqs;
> =20
>  	struct idpf_compl_queue *complq;

[Severity: High]
Does shrinking struct idpf_txq_group introduce cacheline false sharing
across Tx queues in split-queue mode?

Previously, the inline txqs array made struct idpf_txq_group 2080 bytes,
keeping each group's num_completions_pending on separate cachelines.  Now
it is 40 bytes, and idpf_txq_group_alloc() allocates a contiguous array of
one entry per Tx queue, packing adjacent queues into the same cachelines.

On every transmitted packet, idpf_tx_splitq_map() increments
num_completions_pending, while idpf_tx_clean_complq() reads num_txq and
txqs on every Tx completion.  This causes cross-CPU cacheline bouncing
between concurrent Tx queues and degrades multi-queue Tx throughput.

Adding __cacheline_group_begin_aligned/__cacheline_group_end_aligned
separation between the read-mostly fields and num_completions_pending, as
used by the other queue structs in idpf_txrx.h, would avoid this
regression.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207194411.2629=
17-1-joshua.a.hay@intel.com?part=3D2
