Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3828606A32A
	for <intel-wired-lan@archiver.kernel.org>; Wed,  2 Dec 2026 07:15:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=3eBio5fV;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=FVImJrbx
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id B04BA80E21;
	Wed,  2 Dec 2026 07:15:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id X53xuPSMCp3b; Wed,  2 Dec 2026 07:15:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 289D380E9B
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796195748;
	b=WTM7maPX3dSiNu1Nm7wnBdpryNL+yhCtLurdI4P9OFIEZe37O+pQbOQXTDs/MOEfqKKo
	 BDmXFIt2Deuh++wd2XTzq6WVvQoXi7lMk7jiCnJ2of/XYXNvPrln4jYat86TXLBQTTk98
	 t3yllLuFISpttrx+1NXjtgohMkYAz9+COC2hNJpYciTbzkbkSBpTsQBVeXliGG/OXs9BP
	 wZwHS3ev3mdPKfxvXFGzsyyCZKr/Kk3S38lTtkAwpuMjQcY6oX+AAtX1Juv+UdHUqte3Y
	 Xm/mcEhEEgLYGz1mAgyq4Izk4fczefuc83gtOotVgrQRd3nFX/j1akC9iuNi4pSQaiA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796195748;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:X-Mimecast-MFC-AGG-ID:
	 Received:Received:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:
	 References:MIME-Version:X-Scanned-By:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Type:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=ap/+//UIskXbdVsPj9r7vQxbsN6utgOrNeWWvNg10fA=;
	b=YOXlAivhZuHRcOFzxbmiYXFpR+XzsYF4r5fNkgpD38XRah/XNF+316Kv4Wz//d9pDz+/
	 Ii5eJofV5bMe/NTVNOvR391MYVdfkf1V2tG9xofWs8ccI1fR5plaWmquSQUBVodao5vW3
	 /V6Rc8IPsWPIOWzOOug9JZGsxKoQi0R5SKuJn7hbLHjVus0vaSr+iFZsTXlMCQ4Kj9ztY
	 abim7QAobDPqnjaiOK4ls7mjTDB7CM8aOxoDFGI8CTQJktoKEJeSpqGGL3oOzYbUMF3zD
	 MW8A1Wowbu88WKq4jqtHkECL2u2HfGEJKgIc8hCIY+zmSzWZ3LQlOxHc13AAbSfEQmw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=FVImJrbx;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796195748;
	bh=ap/+//UIskXbdVsPj9r7vQxbsN6utgOrNeWWvNg10fA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=3eBio5fVPMxmeoD+ps+Q8zF6V7vQmlWefrLD+A4BHk0SCOwEYfcSk2p/1nom99mlw
	 P0ntQMbkIaLoTYdb2N4Ir6ir2iYmTbiV90GHoVtvIbxuFsOY19YqYTQJlIQl/CDhjB
	 76wf4ucYdvX0cl3hKgRWsE/XBi+BoPeNYDWbbI9cVj+WIoRk3724ybGIhLDZ86aOoQ
	 7lviRnOBa2WdRxc7Pm46kWf2mLgkTWAT0ZUQkElARJtHQCz/buexNf+KzoxQ8j4iDa
	 1MwYJ0xOaD4NLF2uazfl3orqS9lAFdHg8MwSEVfepREEszJPiMzkxFekMGXd45SUjp
	 8xSJ+dH4CQ1hQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 289D380E9B;
	Wed,  2 Dec 2026 07:15:48 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id A4A3E325
 for <intel-wired-lan@lists.osuosl.org>; Wed,  2 Dec 2026 07:15:47 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 8A5EF80E9B
 for <intel-wired-lan@lists.osuosl.org>; Wed,  2 Dec 2026 07:15:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id o_1jWr6IDNyF for <intel-wired-lan@lists.osuosl.org>;
 Wed,  2 Dec 2026 07:15:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 2C6C580E21
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=170.10.133.124
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=170.10.133.124;
 helo=us-smtp-delivery-124.mimecast.com; envelope-from=poros@redhat.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=redhat.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com
 header.a=rsa-sha256 header.s=mimecast20190719 header.b=FVImJrbx
Received: from us-smtp-delivery-124.mimecast.com
 (us-smtp-delivery-124.mimecast.com [170.10.133.124])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 2C6C580E21
 for <intel-wired-lan@lists.osuosl.org>; Wed,  2 Dec 2026 07:15:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796195746;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=ap/+//UIskXbdVsPj9r7vQxbsN6utgOrNeWWvNg10fA=;
 b=FVImJrbxETgu1vqTw5nuZzy13EKeiEwQbI0PXUthW3IcapyuPQilxQmdtnUa2+b2/biPHb
 5gsCVOtxV1Dk/+H/Hvxoa/C8bLvsCHfxLEKragf572oK3kDRrPCSyz9S8w1KV70iCUMAsz
 U4Wg9IGAsknpGkRf1vZLILR+F/yUa1k=
X-MC-Rep: binary re single
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-294-fDM314rMOaChFSsk7b1aqA-1; Wed,
 2 Dec 2026 07:15:39 +0000
X-MC-Unique: fDM314rMOaChFSsk7b1aqA-1
X-Mimecast-MFC-AGG-ID: fDM314rMOaChFSsk7b1aqA_1796195736
Received: from mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.95])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 00E7B1865DCE; Wed,  2 Dec 2026 07:15:23 +0000 (UTC)
Received: from poros-thinkpadp16vgen1.tpbc.com
 (headnet04.pony-001.prod.iad2.dc.redhat.com [10.2.32.116])
 by mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id B98DA7DE; Wed,  2 Dec 2026 07:15:15 +0000 (UTC)
From: Petr Oros <poros@redhat.com>
To: netdev-bot+sashiko@kernel.org
Cc: Petr Oros <poros@redhat.com>, Tony Nguyen <anthony.l.nguyen@intel.com>,
 "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>,
 Aleksandr Loktionov <aleksandr.loktionov@intel.com>,
 Simon Horman <horms@kernel.org>,
 Michal Swiatkowski <michal.swiatkowski@linux.intel.com>,
 Grzegorz Nitka <grzegorz.nitka@intel.com>,
 Paul Menzel <pmenzel@molgen.mpg.de>,
 Wojciech Drewek <wojciech.drewek@intel.com>,
 Marcin Szycik <marcin.szycik@linux.intel.com>,
 Martyna Szapar-Mudlaw <martyna.szapar-mudlaw@linux.intel.com>,
 Ivan Vecera <ivecera@redhat.com>, Alice Michael <alice.michael@intel.com>,
 Jacob Keller <jacob.e.keller@intel.com>,
 Jesse Brandeburg <jbrandeb@kernel.org>,
 Patryk Holda <patryk.holda@intel.com>, Rinitha S <sx.rinitha@intel.com>,
 Aaron Ma <aaron.ma@canonical.com>, netdev@vger.kernel.org,
 intel-wired-lan@lists.osuosl.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net v6 1/4] ice: stop the service task before the PF is
 unloaded
Date: Wed,  2 Dec 2026 08:15:08 +0100
Message-ID: <20261202071511.2527220-1-poros@redhat.com>
In-Reply-To: <179613138179.3146.62995099966356105@kernel.org>
References: <20261130132107.1177185-2-poros@redhat.com>
 <179613138179.3146.62995099966356105@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Scanned-By: MIMEDefang 3.6 on 10.30.177.95
X-Mimecast-MFC-PROC-ID: PsnlFJLMw2fbEl1UgigYxI_H8rpEgLX6Ph1siaMYC_Q_1796195736
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-5.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 01 Dec 2026 13:23:01 +0000, netdev-bot+sashiko@kernel.org wrote:

> - [High] The new early ice_service_task_stop() in ice_remove() does not
>   keep the service work from being queued again during teardown.

Right, v7 makes that stop final. It now also disables the work and shuts
the timer down, so a caller that passed the ICE_SERVICE_DIS test can no
longer queue the work, and a run in progress can no longer arm the
timer after its delete. ice_devlink_reinit_down() and the error path of
ice_probe() still stop only once, both are older than commit
8a37f9e2ff40 ("ice: move ice_deinit_dev() to the end of deinit paths")
and are not changed here.

> Pre-existing issues:
> - [High] This problem wasn't introduced by this patch, but it is a high-
>   severity sibling of the timer use-after-free the patch fixes, in the…

Right, the recovery mode branch of ice_remove() gets the same final stop
in v7, the shutdown closes the armed timer there too.

pw-bot: cr

