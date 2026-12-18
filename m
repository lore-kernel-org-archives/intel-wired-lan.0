Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FD37606A338
	for <intel-wired-lan@archiver.kernel.org>; Fri, 18 Dec 2026 08:35:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=wqzjoaYq;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=JL1bL7oJ
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 73015822DE;
	Fri, 18 Dec 2026 08:35:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id bwhWo9ddQ5cE; Fri, 18 Dec 2026 08:35:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org E796F822CD
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797582955;
	b=PkUcifNFvVbapcVIVSU1YxqBBezOpEndo2NN/kMK5t8Jt9+sbkULZ22dLjAlTCOTDLbX
	 pkL+27rBSu3ZRG8zn7GMKGw86X16+0uBAyc6lXjZLIR1r6FbP1POkGqxfCUQBPCRGhdlu
	 /WWQsn5NGSGgpj72OOS542Xg7A+RgCCfx7semcsrKERiui+VHsLheQ8aPndbk03n8qmtN
	 27JuTtSK+FIIZ3OetWHFIsVhRLw4SobhKk2poJK+gYE7UvVLmQII+ts99fmFYvA8ldcTf
	 yr2CWeYoMlc731ck6JFJlr+GbzFgETNwXk1UvDste3juVtUFUz+LnN2gpGWlRR8MLPw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797582955;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:X-MC-Unique:X-Mimecast-MFC-AGG-ID:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:X-Scanned-By:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Transfer-Encoding:content-type:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=VFPtRxZHmE6BUk+wahZ3ybQQzenpoXDO3/F1uYVSQFM=;
	b=Qz/tIb0gwfA6nrw7e75uUemq6rOfGmyLQ1crVhACWD0LP27V2OOljNaI3VSfonMQnOa/
	 H+giv/knGmnL2noslDr+tFP7aMmCx8kQ1DTMa8gJs7HgeRm78pyftWr2KMnnERoy0Mf0b
	 aM55EwmVVTQWhlMTu/kuDt4v6x/r6P4/2VIqClNw7PEqpCPuSSZshgZDS2rwYD0SKsF2E
	 mjI+MR9OTmIP4gj6DBd/0voRvi3mrtNgh5dNXJM+zVE4/PmmaPN8R+uBXeVOS+XE7S+BW
	 GQ1BGRjkdCD+1OS867watTRUNqQSbkMESmTCAgXebuuOp3Bwok3zL7N98WHISrmZeAw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=JL1bL7oJ;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797582954;
	bh=VFPtRxZHmE6BUk+wahZ3ybQQzenpoXDO3/F1uYVSQFM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=wqzjoaYq38jludQ3ImHHd/k3v9S/98Q7pn5jSoIAWnszLSZyUGyAqF5rbh8VLItAF
	 /sYJLBVtmx+xX6HNIK8qSepd7qTHbup4glPgnfEWwaqi2bfraigUOjQPlS31yVH6xP
	 HCJuGRMJG0S4FkOqCRb4fnCzj/n1l4p1Z/ugTlOhsKP1QI4p+7ivmnxzA5317YMKNL
	 Jz9x6yr1w6J3XyD4pkwIRgKSrlQoyHFvVaJx/x1Z+YG7I+3a5RAWC+O6EhLUeRvxRC
	 UYTr4vjeLfcGKCr4p3b54OfYHGVejl3VHhiOTDvRq8lnXw3r6OUyH84mkjRckvkvE1
	 KjNywawKfR5NQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id E796F822CD;
	Fri, 18 Dec 2026 08:35:54 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id D005FF3
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 08:35:53 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id B5B7F822CD
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 08:35:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id UmcWy3wJHa56 for <intel-wired-lan@lists.osuosl.org>;
 Fri, 18 Dec 2026 08:35:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 5DE4582272
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=170.10.133.124
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=170.10.133.124;
 helo=us-smtp-delivery-124.mimecast.com; envelope-from=poros@redhat.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=redhat.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256
 header.s=mimecast20190719 header.b=JL1bL7oJ
Received: from us-smtp-delivery-124.mimecast.com
 (us-smtp-delivery-124.mimecast.com [170.10.133.124])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 5DE4582272
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 08:35:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797582949;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=VFPtRxZHmE6BUk+wahZ3ybQQzenpoXDO3/F1uYVSQFM=;
 b=JL1bL7oJ3LXGWk2JBE/O6o/Ao2q8GuB5L6wCRQ0+5BI+MM6clC5rQiN7PEPg5x+6hS11nq
 RhebUe31BdMHl1qv++3qG/inuXEmqZeOobxscCVP7b+iel7i1hkJL1mRzXUqqe/FPwQp3/
 5AcS0WJdG52llt8nLYOATfUPSLmNM1I=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-78-R8y5aSEoONa4_9UH0Mo7aw-1; Fri,
 18 Dec 2026 08:35:44 +0000
X-MC-Unique: R8y5aSEoONa4_9UH0Mo7aw-1
X-Mimecast-MFC-AGG-ID: R8y5aSEoONa4_9UH0Mo7aw_1797582941
Received: from mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.12])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id E513C19560B4; Fri, 18 Dec 2026 08:35:39 +0000 (UTC)
Received: from poros-thinkpadp16vgen1.redhat.corp
 (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
 by mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 4D2931956086; Fri, 18 Dec 2026 08:35:32 +0000 (UTC)
From: Petr Oros <poros@redhat.com>
To: Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>
Cc: Petr Oros <poros@redhat.com>, netdev@vger.kernel.org,
 Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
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
 Aaron Ma <aaron.ma@canonical.com>, intel-wired-lan@lists.osuosl.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH net v7 0/4] ice: fix DFLT Rx rule handling for promisc and
 switchdev
Date: Fri, 18 Dec 2026 09:35:21 +0100
Message-ID: <20261218083524.94320-1-poros@redhat.com>
In-Reply-To: <4b925f1c-484c-434e-aaeb-dce328f3a21b@intel.com>
References: <20261202071642.2527605-1-poros@redhat.com>
 <3891eada-4970-4494-a1c5-9097559e6f86@intel.com>
 <4b925f1c-484c-434e-aaeb-dce328f3a21b@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.12
X-Mimecast-MFC-PROC-ID: zhFXegq6aU8zetylbln8P1pzAh9K_0AhvibTEqurPu4_1797582941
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
X-Spam-Status: No, score=-7.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi net maintainers,

Jacob and Tony acked this series on Dec 11 and it has been Under Review
in patchwork since Dec 13. All four patches also have Reviewed-by from
Ivan and Jacob, and the Sashiko findings are all answered in the thread.
It still applies to net as of today. Is anything else blocking it?

Thanks,
Petr

