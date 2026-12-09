Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3788C606A33A
	for <intel-wired-lan@archiver.kernel.org>; Wed,  9 Dec 2026 11:03:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=g37ee5aX;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=TEA4VMLU
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 185D680BB2;
	Wed,  9 Dec 2026 11:03:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id A4d06N8MlZVD; Wed,  9 Dec 2026 11:03:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 7CA50809B3
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796814219;
	b=MUgJ8o1PSIejsSwDxtq+qmV9yejaI0ZRDJ3u7xLjQ31K29oMZofS/3nWMH3X+KlZS5rc
	 KTp9Kb2+wn94IHiPQ3iQXNHWB7406pss87j4Y7cRleTl4wDCBOd/NxxuWJ64EStRVy2IP
	 YFxCwpD3xpCxTXPpFsDAN2AMPk9ebjegdp9F2NhbD8iFMuAkD6vXmJTSRXf1vJoPqIRvc
	 Jz+U74ZmH+et6uIftI/mepb+Rqn+v9x5HQUAWoeZRDt1Lshj3/YqashjA94LPq4+ABrfz
	 9IOaebF+E8npYBJXJNM5dfn6vt05nnvAdzRfCrbJLcued0DGY5isI3ZnIWiyVx77gXA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796814219;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:X-Mimecast-MFC-AGG-ID:
	 Received:Received:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:
	 References:MIME-Version:X-Scanned-By:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Transfer-Encoding:content-type:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=xCcqLrOWU1VHYXwI4EUGpe/6J0idrBoePxpkj89Fw9E=;
	b=lJ+O1wNJq2oga/KUNy5hdlymYW+jp89YJdQvdXyzv6MQFySA236jP1HSVITX3zGVfs7j
	 ddYfDrVf+fxLQVvOf17IWLgQLNxteiKI67FjENasoEUpGXycCmzrS6f9RLIjuGrHg1kEg
	 AorG5dOLvJJEIB2GpalRwdGlYlNM44Mksgig3mn0VdMWRJQWHvvtENRcMhkqRkGEFfSLE
	 nDe65C2ANbMasa4XOMj2BU5OX6D1Aluy/a6Fk6ozO+wTHLywdAs8D5uoUnz/N9WE/AAtS
	 44N+yTGYUGhMvV8lC9A9Bnpo2eQKwqcAdWaYcSn0JB5GVFgM34xlzl338uIg9vihprA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796814219;
	bh=xCcqLrOWU1VHYXwI4EUGpe/6J0idrBoePxpkj89Fw9E=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=g37ee5aXAyabt6Nz629o83XpEM7rsaQEe7JQCIKwYrw570a6+TuAygLwFI1oTAts5
	 B9rEhvrgeuN1X89i1099KGPNdKUPIxyJALi0nGVOhpCTNbbcCDGIIP5frFsfUjWJmv
	 t3e0iPnIrmYHsRHL7Bp6cpWk1GgBb50fnJwSV9cs0ra5A0fTOx9HrSg0L9TrBRZf3f
	 cnvD6hdLrZzdwlE/cuxhZSh+J0GZEpuJQAZikEB09au+BmyTY9P2vZgkqF9EWufcC7
	 uEO1WRFCW5oW93gmH8yjUC+8XURah/65mlXLshztUETg1HmMqPD/4uli3WOhpc2as2
	 cmt/qgQOEPoKg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 7CA50809B3;
	Wed,  9 Dec 2026 11:03:39 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 739AA9E2
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 11:03:38 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 658AF400E2
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 11:03:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id NP_CaMX5_8BB for <intel-wired-lan@lists.osuosl.org>;
 Wed,  9 Dec 2026 11:03:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org A0A8540076
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=170.10.133.124
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=170.10.133.124;
 helo=us-smtp-delivery-124.mimecast.com; envelope-from=poros@redhat.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=redhat.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com
 header.a=rsa-sha256 header.s=mimecast20190719 header.b=TEA4VMLU
Received: from us-smtp-delivery-124.mimecast.com
 (us-smtp-delivery-124.mimecast.com [170.10.133.124])
 by smtp2.osuosl.org (Postfix) with ESMTPS id A0A8540076
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 11:03:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796814217;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=xCcqLrOWU1VHYXwI4EUGpe/6J0idrBoePxpkj89Fw9E=;
 b=TEA4VMLUN6SgyHPJMrH/pafj6HYBYcZo5882Qisw2OEL/MrZD9UvuM3MvxN+vn2wlKcJX5
 AZbXtncrO0EozgH3QgJ2AKwmwAmgKaOqJSodoRHtoDsoAXpAd2UdgXZ70J+gT+uNKsvrY8
 0KgjlHqKuiFXmRHIJmC9Yh5o6X9bqq0=
X-MC-Rep: binary re single
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-368-_BcLBrloMeuY3aO5Lk8scQ-1; Wed,
 9 Dec 2026 11:03:30 +0000
X-MC-Unique: _BcLBrloMeuY3aO5Lk8scQ-1
X-Mimecast-MFC-AGG-ID: _BcLBrloMeuY3aO5Lk8scQ_1796814207
Received: from mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.12])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 4E9C31967C41; Wed,  9 Dec 2026 11:03:27 +0000 (UTC)
Received: from poros-thinkpadp16vgen1.redhat.corp
 (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
 by mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 7C08819560AB; Wed,  9 Dec 2026 11:03:20 +0000 (UTC)
From: Petr Oros <poros@redhat.com>
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, anthony.l.nguyen@intel.com,
 przemyslaw.kitszel@intel.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 aleksander.lobakin@intel.com, ast@kernel.org, daniel@iogearbox.net,
 hawk@kernel.org, john.fastabend@gmail.com, sdf@fomichev.me,
 henry.w.tieman@intel.com, anirudh.venkataramanan@intel.com,
 michal.swiatkowski@linux.intel.com, jbrandeb@kernel.org,
 preethi.banala@intel.com, kiran.patil@intel.com, dan.nowlin@intel.com,
 stephen@networkplumber.org, intel-wired-lan@lists.osuosl.org,
 linux-kernel@vger.kernel.org, bpf@vger.kernel.org,
 alexander.nowlin@intel.com, aleksandr.loktionov@intel.com,
 ivecera@redhat.com
Subject: Re: [PATCH net v2 09/10] ice: program multicast magic wake before
 tearing down the main VSI
Date: Wed,  9 Dec 2026 12:02:43 +0100
Message-ID: <20261209110246.1130521-5-poros@redhat.com>
In-Reply-To: <179676856564.3148.17705932843715031405@kernel.org>
References: <20261207102028.1027184-10-poros@redhat.com>
 <179676856564.3148.17705932843715031405@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.12
X-Mimecast-MFC-PROC-ID: 5ohtwcjq_ttezgYbLCfhoFoZG_T8G4KarVWwNm9mGow_1796814207
X-Mimecast-Originator: redhat.com
Content-Transfer-Encoding: 8bit
content-type: text/plain; charset="US-ASCII"; x-default=true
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 08 Dec 2026 22:22:45 +0000, netdev-bot+sashiko@kernel.org wrote:
> [Severity: Medium]
> In its new position, ice_setup_mc_magic_wake() runs while the netdev is
> still registered and before ice_deinit() sets ICE_DOWN. Can a later
> ndo_set_mac_address call undo the WoL setup that was just sent?

[...]

> The commit message says the call is placed "as it was done before that
> commit". Since ICE_DOWN is no longer set at this point, does something
> else need to block MAC and WoL changes between here and ice_deinit()?

Correct, the old code had ICE_DOWN set by then and the patch does not
bring that back. I see the sequence on E810 with WoL forced on, for a
bonding slave the write from ice_setup_mc_magic_wake() is followed by
the one from the address restore. Without the patch nothing is
programmed at all, so a bonding slave that gets its address restored on
unregistration ends up no worse than today, and every other port gets
the wake setup back. Blocking address changes for the rest of
ice_remove() is a separate change, I will send it as a follow-up.

