Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2265C606A330
	for <intel-wired-lan@archiver.kernel.org>; Thu,  3 Dec 2026 10:56:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=Bq+2l8mP;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Xrk2mDZA
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 0692D40A3B;
	Thu,  3 Dec 2026 10:56:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0FP8tKkbcVM0; Thu,  3 Dec 2026 10:56:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 6367C40A3F
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796295404;
	b=p3A6RpDQNkc5s4aM3g/RBavKM7JHBMtrAAlLQH2K+K1TJ32MoYAOd2vSpebQt4Utd+w6
	 aBqAybMaDLTsx1rctapfqjKgNrlPqyopP1hLFU6dgomPXF94NjtkIVIl5pE/Ur8TOD9mC
	 53JmbIKjmvjxNrSBFmEpjC+hgvf9rtXe+9GD5EUkychHz535KJTP3kWLuEOLwwjhkqg0C
	 SpP9/PFFlZfKgIzv3vaTXJHjKpLepbitwq7HiR0NiyJLvuyTNbAr+zCLmIQTqUAn6WF/Q
	 6gN6a34vhHXTwqiTeZMC16EVllBzNEYakgfxltjYmS4Ksds890b6VZaCrPTSjXjZlaA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796295404;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:X-Mimecast-MFC-AGG-ID:
	 Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:
	 Cc:References:From:In-Reply-To:X-Scanned-By:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Language:Content-Type:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=etuKqm1K0PZL64HJiV9LqvBEc/sWtysigT5C86cT7nY=;
	b=TSRuBj+Mp2enyXW4ogyt/5yQx0iws2et5VOG0LD/y5ZzwpGoa5IdooZeGKMI/zHNmaZM
	 nJ5eimX/ga1sUVxAphgTzwaZkhLUsnIRioVnKAte2R8hvCjoe2nqvV2ImZ71OW5HrZlMR
	 snQF0hQnCtXyi38C8DdhbnzizpclA1uLGOwlAk1E5lFmLlpS1weB35rIU/FykdoPwjpmd
	 YmfxECDRbZRndwbQnQAml2raWCy3RzxSGRgkO0s2Qi8XPSHu0rQcVKq8vvG1egRbryYCH
	 WXfHhqLD6IQwULBotNwy17+Cgh/nKmFqNn+bV1eBSad/Ufa24ISK1FS3b0QspiM1gEA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796295404;
	bh=etuKqm1K0PZL64HJiV9LqvBEc/sWtysigT5C86cT7nY=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Bq+2l8mPqqQQ+vju6d0lM3gS1vbwaGzJJRMYMBbusTNkFvgna5r9is8A8ZBMksWYm
	 1/shBDZZQzXllphdEpqTQVHwy+3MVMmwJqjnP4Nw7SoR/EflTzVHQ51mk2DL6ZvRfF
	 8F20M8u+JpCdfaySiwMrxl1bEy6WK6e7lSHXmJkGMFGwr9gO2WiFIIFmuO1X0D/ZfG
	 VjUH59B8gF+ANf61y9JCt6WTX5mhJwVSjxLTpWIM62KJ6DjknkC6FlHFPaz+6islgM
	 oqTBsA26IRjxq1mvZEJzbnqKHNP7hebdayaHaaYL8hQRV7JdcT5znGP4E6NiPkzPZq
	 6ogyfjYUlqu1A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 6367C40A3F;
	Thu,  3 Dec 2026 10:56:44 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 41A4B3DB
 for <intel-wired-lan@lists.osuosl.org>; Thu,  3 Dec 2026 10:56:43 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 27D4061698
 for <intel-wired-lan@lists.osuosl.org>; Thu,  3 Dec 2026 10:56:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8RSjEm_q27gh for <intel-wired-lan@lists.osuosl.org>;
 Thu,  3 Dec 2026 10:56:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 2239B61694
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=170.10.133.124
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=170.10.133.124;
 helo=us-smtp-delivery-124.mimecast.com; envelope-from=ivecera@redhat.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=redhat.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256
 header.s=mimecast20190719 header.b=Xrk2mDZA
Received: from us-smtp-delivery-124.mimecast.com
 (us-smtp-delivery-124.mimecast.com [170.10.133.124])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 2239B61694
 for <intel-wired-lan@lists.osuosl.org>; Thu,  3 Dec 2026 10:56:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796295400;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=etuKqm1K0PZL64HJiV9LqvBEc/sWtysigT5C86cT7nY=;
 b=Xrk2mDZAqXvMqM2Y11ogdERs4nZQm7jgElX/Hoq7uPJjTbNh0V2KHcEspvDrFJTmfnYti4
 sz/91bJ3+T8gWS1oS8aoMA2pWnxPbdRfE8KSjlZ5j75fde7a4JyCbBVyZdnaA2f3TrVwlQ
 Kr1r0oMvTAClyPchWswMiw1ZppN1DQU=
X-MC-Rep: binary re single
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-544-ZH14CmdVP9aCrJh2EOw7kQ-1; Thu,
 3 Dec 2026 10:56:36 +0000
X-MC-Unique: ZH14CmdVP9aCrJh2EOw7kQ-1
X-Mimecast-MFC-AGG-ID: ZH14CmdVP9aCrJh2EOw7kQ_1796295394
Received: from mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.4])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 213451978C9A; Thu,  3 Dec 2026 10:56:33 +0000 (UTC)
Received: from [100.91.101.41] (headnet04.pony-001.prod.iad2.dc.redhat.com
 [10.2.32.116])
 by mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 9187230001B9; Thu,  3 Dec 2026 10:56:26 +0000 (UTC)
Message-ID: <0394c202-828a-42ad-8c11-774eaf912c65@redhat.com>
Date: Thu, 3 Dec 2026 11:56:25 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net v7 2/4] ice: do not leave switchdev mode while
 subfunction ports exist
To: Petr Oros <poros@redhat.com>, netdev@vger.kernel.org
Cc: Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Aleksandr Loktionov <aleksandr.loktionov@intel.com>,
 Simon Horman <horms@kernel.org>,
 Michal Swiatkowski <michal.swiatkowski@linux.intel.com>,
 Grzegorz Nitka <grzegorz.nitka@intel.com>,
 Paul Menzel <pmenzel@molgen.mpg.de>,
 Wojciech Drewek <wojciech.drewek@intel.com>,
 Marcin Szycik <marcin.szycik@linux.intel.com>,
 Martyna Szapar-Mudlaw <martyna.szapar-mudlaw@linux.intel.com>,
 Alice Michael <alice.michael@intel.com>,
 Jacob Keller <jacob.e.keller@intel.com>,
 Jesse Brandeburg <jbrandeb@kernel.org>, Patryk Holda
 <patryk.holda@intel.com>, Rinitha S <sx.rinitha@intel.com>,
 Aaron Ma <aaron.ma@canonical.com>, intel-wired-lan@lists.osuosl.org,
 linux-kernel@vger.kernel.org
References: <20261202071642.2527605-1-poros@redhat.com>
 <20261202071642.2527605-3-poros@redhat.com>
From: Ivan Vecera <ivecera@redhat.com>
In-Reply-To: <20261202071642.2527605-3-poros@redhat.com>
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.4
X-Mimecast-MFC-PROC-ID: KstwWfo2GKtv54LlXA4Ie5jhMM9j8zAqD4YMY7XOjWw_1796295394
X-Mimecast-Originator: redhat.com
Content-Language: en-US
Content-Type: text/plain; charset=UTF-8; format=flowed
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,USER_AGENT_SANE_1 autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/2/26 08:16, Petr Oros wrote:
> ice_eswitch_mode_set() refuses a mode change only while VFs exist, but a
> subfunction port has a representor and a switchdev session too. devlink
> core usually refuses the change first, because of the devlink rate nodes
> the representors export, but ice exports none while DCB is active. A
> switch to legacy then destroys the representor xarray under the running
> session and the uplink stays in its switchdev configuration. Deleting
> the SF port afterwards frees its devlink port while it stays
> registered, so a later devlink port dump reads freed memory.
> 
> Refuse the switch to legacy while subfunction ports exist. Check
> pf->dyn_ports, which only changes under the devlink instance lock held
> here, while ice_sf_dev_probe() can change the representor xarray
> without it.
> 
> Found by AI code review. Reproduced on an E810-C (FW 8.1.1, ICE COMMS
> package 1.3.55.0) with the firmware LLDP agent off, without kernel
> changes:
> 
>    dcb ets set dev $PF tc-tsa all:ets tc-bw 0:50 1:50 prio-tc 1:1
>    devlink dev eswitch set pci/$BDF mode switchdev
>    devlink port add pci/$BDF flavour pcisf pfnum 0 sfnum 88
>    devlink dev eswitch set pci/$BDF mode legacy
> 
> The last command succeeded, the representor netdev stayed registered
> and promisc off no longer took effect on the PF. Deleting the SF
> port then returned 0 and the next devlink port list read its freed
> devlink port, KASAN reported a slab use after free in
> devlink_nl_port_fill(). With this patch the mode switch fails with
> "Remove all subfunction ports before changing eswitch mode", after
> the SF port is deleted it succeeds, and promisc off takes effect
> again. No kernel selftests cover this.
> 
> Fixes: 977514fb0fa8 ("ice: create port representor for SF")
> Signed-off-by: Petr Oros <poros@redhat.com>
Reviewed-by: Ivan Vecera <ivecera@redhat.com>

