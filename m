Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8E9E606A695
	for <intel-wired-lan@archiver.kernel.org>; Wed, 30 Dec 2026 01:41:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=ppatEbz/;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jhwl27NP
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id AC30460680;
	Wed, 30 Dec 2026 01:41:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2dyF8y3urA5m; Wed, 30 Dec 2026 01:41:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 27B1260681
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798594905;
	b=nEpVijTZ5RZR1XlLvvOLf8fnz12gQdHnfn2sRVTX6pL2RZTzb17LKm7krK1iQXRGJ+KF
	 nRi4UP371vSpwCwhW4pYYjIs7t1K92+hBL7osQMtxbICOB3vJ1YzwesFrsjfEA3IYBa+i
	 uSiPgYqoMtlFZkFKSrfBlwIU+Cz8/LpscUfg0NgSnadA209A6zt5SUxAgPWbC8tFA0Doh
	 6x/QefEfoS5axLy2h/RIUvS5hS3ZaifdSCgBQKF7VsG6AN9pBy0UBHHN/Ee0qdPQs645Y
	 3WOHxBnGwCVeo94PSwGtCFanBlGOXF43cA8t3WKJw1qYBnINv+NApUFKl0nOmLsN/Uw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798594905;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=CywDNXaFnZFEsqnazjhvzMXh6JZd1zMNH4PZeQIEe6c=;
	b=IfZF6AqyvDcgndnrZyZA8qrHGiUSWbeO1XtGQmwAAStgzQ71MhvnostdwY75mqrZE2UY
	 enEtqh2PrQ8snT20hU9MqQUHSn7uIDq0aL2Lf61aA7fYd0WnYoev61Wc3Ozx+9++vLN6p
	 siTvMLfRyHc4mAmbr5H1P8i3b39Tb3ItYBXJJgV0E3+LbxWwV/rZEJj8oV4OHbDp5S6HP
	 DZQLoQrtNf73bkEbKSoe8zy4rBhKB4kyoXRvokcenuXke4INSzM0XUHd8j8UttUrYwGXc
	 KsabCj4++Yy3i1/DJcPnpMLlyEmdbXWUG95Bbhh2/rm3dncSb43sPYKlwbwP0gn0dOQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1798594905;
	bh=CywDNXaFnZFEsqnazjhvzMXh6JZd1zMNH4PZeQIEe6c=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ppatEbz/WOH7yPh3KCfGNqfn6w+YVlXLguvX1IE5KJQsExT/ODGRO0qgKpIeU++uk
	 6rnQMwHN28xM1slpJzvegllPqNLsr72efZxp5uqdJ0yMGiQZ3u2QKMPJrwSbCEzbw3
	 eBATsHWxsmsc0wMdJNlsJPH5+VfcDOgxBN77j0SmVeOeHXUVscKGZLoS4DGYOj0wBX
	 NM/uHSMVAq6uXO/2/m/mmU5Wz17f455gtFsivRx4YkSWraddGzV4bFoQcyUnJORuXB
	 LZIOkcD1t3xiiPQ0ufj53Qj0KEe+vHFjrsRNIc0KOcSpRAn+3rJxtdWVhlxbZ9D5RG
	 0EcjdftfqzfLA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 27B1260681;
	Wed, 30 Dec 2026 01:41:45 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 27BDA106
 for <intel-wired-lan@lists.osuosl.org>; Wed, 30 Dec 2026 01:41:44 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 19AA24043A
 for <intel-wired-lan@lists.osuosl.org>; Wed, 30 Dec 2026 01:41:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id G0oN_HH5xaSA for <intel-wired-lan@lists.osuosl.org>;
 Wed, 30 Dec 2026 01:41:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 501464033B
Authentication-Results: smtp4.osuosl.org; arc=none
 smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org;
 envelope-from=kuba@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=Jhwl27NP
Received: from sea.source.kernel.org (sea.source.kernel.org
 [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 501464033B
 for <intel-wired-lan@lists.osuosl.org>; Wed, 30 Dec 2026 01:41:42 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id BD43440BFC;
 Wed, 30 Dec 2026 01:41:42 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 18E811F000DB;
 Wed, 30 Dec 2026 01:41:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798594902;
 bh=CywDNXaFnZFEsqnazjhvzMXh6JZd1zMNH4PZeQIEe6c=;
 h=Date:From:To:Cc:Subject:In-Reply-To:References;
 b=Jhwl27NPFufUKvcTKyjrIn9BGG/coIDxHtc2QVi3qsDwYtGfGp3fJ1EZeS0+bIYQh
 BiVtMZrRT7KGOKwaSjSW0jS4vRrddS7Hibl9T7+qL6K+/rTn86S5/UPtDjTLWKIa+o
 vJkstuxS2zxOW76jdLkuXWO9EwVEjzqCTnAc92coboTTKVA1gv4X11YTQkKo8NfZpO
 L4X+H/UPItfhsxvnxGhLtyggrcZqn/Pigy3txIihoWuSlj/nVCNSd1J7AY0RsqgiTA
 2b0AkeUrzlZR0rQjNpW3KpCbAJ5pgOmzqavFfAm0IxFiBVxcgDbvg7MD+GrB68jAJO
 spCjc8Fu/wWmA==
Date: Tue, 29 Dec 2026 17:41:41 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Brian Vazquez <brianvv@google.com>
Cc: Brian Vazquez <brianvv.kernel@gmail.com>, Tony Nguyen
 <anthony.l.nguyen@intel.com>, Przemek Kitszel
 <przemyslaw.kitszel@intel.com>, Andrew Lunn <andrew+netdev@lunn.ch>, "David
 S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Paolo
 Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>,
 intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org, Madhu Chittim
 <madhu.chittim@intel.com>, Joshua Hay <joshua.a.hay@intel.com>,
 linux-kernel@vger.kernel.org, David Decotigny <decot@google.com>, Li Li
 <boolli@google.com>, Emil Tantilov <emil.s.tantilov@intel.com>, Paul Menzel
 <pmenzel@molgen.mpg.de>, Aleksandr Loktionov
 <aleksandr.loktionov@intel.com>, Samuel Salin <Samuel.salin@intel.com>
Subject: Re: [PATCH net v3] idpf: wait for the reset completed state in
 idpf_check_reset_complete()
Message-ID: <20261229174141.537b2cc6@kernel.org>
In-Reply-To: <20261221194622.948378-1-brianvv@google.com>
References: <20261221194622.948378-1-brianvv@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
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
X-Spam-Status: No, score=-7.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 21 Dec 2026 19:46:22 +0000 Brian Vazquez wrote:
> PFGEN_RSTAT[1:0] / VFGEN_RSTAT[1:0] (PFR_STATE / VFR_STATE) encode the
> function reset progress as a 2-bit state, not a flag. From the IDPF
> specification [1], "PF Reset Status - PFGEN_RSTAT":

Please address sashiko's complaint
-- 
pw-bot: cr
