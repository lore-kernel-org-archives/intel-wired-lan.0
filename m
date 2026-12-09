Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07F99606A338
	for <intel-wired-lan@archiver.kernel.org>; Wed,  9 Dec 2026 11:20:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=lH4HMsR4;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=RhEwgjy8
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id E03984051C;
	Wed,  9 Dec 2026 11:20:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0sp4PeEgYhwf; Wed,  9 Dec 2026 11:20:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 5882C4052F
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796815215;
	b=d0rxmBp3yt2+Kl8SnzcMsntOrFCbYubT8Pvbtogiw4wBdiveW03ho7xjUHag0gp5veqF
	 x+h8Zk5EjF0rgp+xTcxP8XUdSl1dUed9AuBg/wZ3+R2mFC48x3DeMlaPMlP9dZ9IFUd+y
	 NGIlQdWKGL/jIVFfpqrSOpNA3IkZGgcY3S6wvsIeMycUEt4BOBZBo+J4SPAGh8Yn0GLkm
	 p9pcWkzA771dgykhT9XO24w5daEy3y4jbudEDOh/6Q0pz6TMfvY5Iial3vAlG9xI3gANY
	 4uvekfe9aQctIIY6B66pkwIkwqUSBqYTp0spEt0MKnygN/ac9isvJmxslCnNUECAvKg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796815215;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:X-Mimecast-MFC-AGG-ID:
	 Received:Received:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:
	 References:MIME-Version:X-Scanned-By:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Transfer-Encoding:content-type:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=17PZV3LGEIq95VGYVSwoOXNxHHqZ6XSWXwtiBHsSxec=;
	b=GBTKlk7vcQ2OXu+SMPWLN171KYndc4nmCD84jettJlNM9i2qPnANmiv9V4Wqu+aND4La
	 X0UCI5tDpnTtWHaXDCLLIrcdtYQcz3+xE4rbvk6SamgyOxDXtAUzPFkbhk/UMRkrpBWQi
	 xJbQgbycNn9BzUpkwFQniXc3VEikNa5nPY+NS7jbX23gS2E9QkH0tyNruBz9etExBTqy+
	 vzY70xHDE71XjWLm9b7lPV6sZTeMAQyJD0xn2JmgyzUk5ZKZyP64M+/qDVrX6VLq9i9Oc
	 PF7nu5MMd6bJtEc0JmcZsJsB69N3VTLZTFWwEaMMTjkX709TCgP66R5Uw1pJLKh9exg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796815215;
	bh=17PZV3LGEIq95VGYVSwoOXNxHHqZ6XSWXwtiBHsSxec=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=lH4HMsR4mmyLVvTta3eoFVzw2kDDTroFy6oHI9e5imgfRK+fCQ7HnBR1nnsiwqMas
	 qz1esWyEGXTDn2n4V9HH+bfKbpR+raqhSw4EfiTBPRgXrocV2aLcT9QpMBCzQWmz7D
	 Ux7H0WolSDdSPTdbIOk2p2kLSvV/y7ErBQhLwMZ6GL72d+XxaeHxRp/qoUQADOtih1
	 +ZJP76MAPKD13VmD4Q1jaWXr082i1/BomWhQ8rbQIItiNjubzU5qkibZLIpP6nGi/f
	 ls+cniHmM1IG7hw+KVFxPWRJG6TBfiprK+oOYjqY+5FZi3NakA3DbgqhiVsFmYd5Ll
	 n4omZxqZZId6g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 5882C4052F;
	Wed,  9 Dec 2026 11:20:15 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id B0AC29E2
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 11:20:13 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id A28DD80D18
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 11:20:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Wc6IZ1XlgHqt for <intel-wired-lan@lists.osuosl.org>;
 Wed,  9 Dec 2026 11:20:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 663CE80D15
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=170.10.133.124
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=170.10.133.124;
 helo=us-smtp-delivery-124.mimecast.com; envelope-from=poros@redhat.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=redhat.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256
 header.s=mimecast20190719 header.b=RhEwgjy8
Received: from us-smtp-delivery-124.mimecast.com
 (us-smtp-delivery-124.mimecast.com [170.10.133.124])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 663CE80D15
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 11:20:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796815212;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=17PZV3LGEIq95VGYVSwoOXNxHHqZ6XSWXwtiBHsSxec=;
 b=RhEwgjy8gzsgMzZQ1gwCkwL78f2HZvgfw/OaF8Fm2y+ZoUgjpdLkAS1m+piNfe7CTR3Uzn
 hZ2X8ZJvP/C9ZusilgOd2HMk5GPUdykiEsn8uuU54F5t8q8VZviGz3Q9zCmGYl11AUld3v
 9BtbAW8tLIELVDLHBmGxc7V3Dl6pwcA=
X-MC-Rep: binary re single
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-606-oFZurI4GMN-Xd1LeaCrA4A-1; Wed,
 9 Dec 2026 11:20:06 +0000
X-MC-Unique: oFZurI4GMN-Xd1LeaCrA4A-1
X-Mimecast-MFC-AGG-ID: oFZurI4GMN-Xd1LeaCrA4A_1796815205
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 9861D180A228; Wed,  9 Dec 2026 11:20:05 +0000 (UTC)
Received: from poros-thinkpadp16vgen1.redhat.corp
 (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
 by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 5F472195605E; Wed,  9 Dec 2026 11:20:04 +0000 (UTC)
From: Petr Oros <poros@redhat.com>
To: sashiko-reviews@lists.linux.dev
Cc: netdev@vger.kernel.org, intel-wired-lan@lists.osuosl.org,
 bpf@vger.kernel.org
Subject: Re: [PATCH net v2 07/10] ice: take the switch rule AQ error from the
 response descriptor
Date: Wed,  9 Dec 2026 12:19:55 +0100
Message-ID: <20261209111958.1145471-3-poros@redhat.com>
In-Reply-To: <sashiko-outbox-256172@kernel.org>
References: <20261207102028.1027184-1-poros@redhat.com>
 <20261207102028.1027184-8-poros@redhat.com>
 <sashiko-outbox-256172@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.17
X-Mimecast-MFC-PROC-ID: MnD0xQQ1DilWSOvSE7nNWy1pWiAmihI6kGmLVeqQCkc_1796815205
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

On Tue, 08 Dec 2026 10:22:02 +0000, sashiko-bot@kernel.org wrote:
> [Severity: Medium]
> Can this miss MAC filter overflow handling when a shared MAC filter
> exhausts firmware VSI list replication resources?

[...]

> Because err is -EIO, ice_vsi_sync_fltr() skips forcing promiscuous mode,
> re-arms the filter changed bits, and causes ice_sync_fltr_subtask() to
> retry endlessly while repeatedly logging "Failed to add MAC filters".

There is no endless retry. __dev_uc_sync() and __dev_mc_sync() count an
address as synced once ice_add_mac_to_sync_list() has queued it, so the
next run of ice_vsi_sync_fltr() has nothing to add and returns 0.

Nothing is forced on in the overflow branch either.
ICE_FLTR_OVERFLOW_PROMISC is not read anywhere else, and with
promisc_forced_on the code below only acts on IFF_PROMISC, which the
overflow does not set. What a failed VSI list allocation loses with
this patch is the "Reached MAC filter limit" line.

> Translating LIBIE_AQ_RC_ENOSPC to -ENOSPC on allocation failure in
> ice_aq_alloc_free_res() would preserve the overflow path.

ice_aq_alloc_free_res() is a common helper and the translation would
change the return value for every caller. That is not part of this fix.

