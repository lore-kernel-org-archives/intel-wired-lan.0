Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E3A4606A31F
	for <intel-wired-lan@archiver.kernel.org>; Wed, 30 Dec 2026 01:40:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=EvqeYYmi;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BI+hQ1xJ
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 78B0A6068F;
	Wed, 30 Dec 2026 01:40:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Mzm7lTxbvdOH; Wed, 30 Dec 2026 01:40:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org F076360681
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798594816;
	b=HlVrLkQ+pG67EI0FxvkSoPjM1WMjNsjIlFX+beP3VXFulwlSOffZy3f0F9y8fKQ1p1HK
	 o8sQIqucH57KYqsoEsd5nopjrEWlCQwz/aesgoGuCc+HRMhnuP1ZvdrKCPrf/FusAPpmM
	 Ao9ExXyvJr6mnfymBzKFDe0Jplzjo/dEtoB4pjzTdR6gIPMRrh9c8qGFe/05ouZgn2RGJ
	 oseQ7vKzh0xSMg/Jukwlc35CnXV4wIBOvCoJci2dvT/pszDzL0Teb7Q1H3trWIvSWbJk2
	 8pdmfWVzIT5812N+VOdKGm5Vsp2LwWEmkWWPcduG9svWjZBCzMw6HsOqzkjlXKgN8gw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798594816;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=5KjoMPQu4Z8yRpc7e1fSRjhcTfknfoOeN5GrD8dmKm0=;
	b=q6FTiHjKIj27xbpFNv4W9dN3JBYKq6GskHgV3Nbd5clqmrI7XFMoR7U/MqwUFwNgnhq/
	 NcfEleS2nnYKngzHvAqeHwNr68yOCTRTlBjMXVm+DW9tjrrj9amcvgoHzhfmM1q6lYgio
	 RgVn9LdSjmtF4jYECNCDkID2SDFgtT27YZyQRMQOBYqeBh087iWQAhCzrcsTRLrAdohUV
	 Cc4reZiAoPrY5i/t5k7T7ZvciaSbwtLSoUDBb1q3j+j7Wbb+GS38/muY8Kh6q833Rj8FK
	 dISmNHdOt5jJHMfLZH2GmL1K4wvKxvOXL5Pf6aNDQn+3moalEezhHXX8CR1ebsHqpnQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BI+hQ1xJ;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1798594816;
	bh=5KjoMPQu4Z8yRpc7e1fSRjhcTfknfoOeN5GrD8dmKm0=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=EvqeYYmi2FExIMCDbPYKoZvnoeKl3/zw7rTRARERCFCQ4hC6FM8OulbidgaWBDIeI
	 UlT7PjtOEPuh4BDkYqVns9pMZ6Yl5E4+h5FX/I34sWDZcJqd65qPvPEL0D2aMaA2K1
	 Pxx4muquWgz4GWcOPBu7SXLFoK6Z60CKM6mj/AHA31vtU3d6XHWPnBgWLxZxcSn06O
	 xZ33Y7U0EVR9yvQBrO6aFHu7po9pcZgd/V1kIVY6oUhaTEko/tFTb4U/x7D/NpVGOu
	 ZA5I7PhKD24a2ToU4RK5JxviIUXsHY/+JkrcU2MM8LQzrYpqHKoy4DUlFx0giPZFQL
	 bKqCgPgBrXkGA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id F076360681;
	Wed, 30 Dec 2026 01:40:15 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id AF598106
 for <intel-wired-lan@lists.osuosl.org>; Wed, 30 Dec 2026 01:40:14 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 9550960681
 for <intel-wired-lan@lists.osuosl.org>; Wed, 30 Dec 2026 01:40:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id kaJq-k5amShd for <intel-wired-lan@lists.osuosl.org>;
 Wed, 30 Dec 2026 01:40:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 10E5860680
Authentication-Results: smtp3.osuosl.org; arc=none
 smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org;
 envelope-from=kuba@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=BI+hQ1xJ
Received: from sea.source.kernel.org (sea.source.kernel.org
 [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 10E5860680
 for <intel-wired-lan@lists.osuosl.org>; Wed, 30 Dec 2026 01:40:13 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 1C5F943A36;
 Wed, 30 Dec 2026 01:40:13 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7EB6D1F000D9;
 Wed, 30 Dec 2026 01:40:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798594813;
 bh=5KjoMPQu4Z8yRpc7e1fSRjhcTfknfoOeN5GrD8dmKm0=;
 h=Date:From:To:Cc:Subject:In-Reply-To:References;
 b=BI+hQ1xJrqD40MmiwenqpssIwWWUYALNkEnUH3+O6/6HQiEngVivq0as81bHBkDMU
 D65593r8238njVBC0rXZC58y1APwrt4nkcl4zs3cV+7sLtyR/yuL0OhX1q1gJZNLJn
 RqHUsR/9LMC9ejwqezm8/t3qc1+y1SaDw/YzjKvvfEfl0o4d7zKlQXhMA3zEmib94D
 hu1encx3DOgBkTUnu/53GN7whyz5cQzrE4f0LooSvuGDuQj87/AKcCJe5YlMKirmdL
 EqJxVsv4vokKzA1SDfRRaOABNmO1iZYw+xAQfZ1UJWCEazxNuAGqlQ6fxsJaZ9d5AH
 9Ypgg24vq7VIA==
Date: Tue, 29 Dec 2026 17:40:11 -0800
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
 <boolli@google.com>, Emil Tantilov <emil.s.tantilov@intel.com>
Subject: Re: [PATCH net v2] idpf: add read memory barrier when checking Tx
 completion descriptor
Message-ID: <20261229174011.615aaea5@kernel.org>
In-Reply-To: <20261221194522.946791-1-brianvv@google.com>
References: <20261221194522.946791-1-brianvv@google.com>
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
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 21 Dec 2026 19:45:22 +0000 Brian Vazquez wrote:
> In idpf_tx_clean_complq(), the driver checks the generation (GEN) bit in
> qid_comptype_gen to determine whether hardware has written back the Tx
> completion descriptor, and then reads the remaining fields (qid,
> compl_type, and q_head_compl_tag).

Let's try to address the sashiko complaint in the same patch, no?
-- 
pw-bot: cr
