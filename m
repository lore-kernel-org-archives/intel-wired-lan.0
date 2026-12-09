Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F35DC606A31D
	for <intel-wired-lan@archiver.kernel.org>; Wed,  9 Dec 2026 11:03:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=dmmRCju+;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=dHeyA7Rz
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id D64CE80BD2;
	Wed,  9 Dec 2026 11:03:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id zalTN4S48Jog; Wed,  9 Dec 2026 11:03:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 59C0380A47
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796814225;
	b=p7NOFZIzAUWGvUvb1gactxDLu73R5YVn6EfG1Chx5mEs8yXgwPZShpyJJBW/sLFaPNMW
	 mcphqII1/SbLusBdfGqohkrgx21pMenoRXT/xN/Ut89hItUSj1lqBVwAKhCu1YxfEBD4/
	 IhsgHs//e2yVf4lTBxaPWT+gjzdy+WIrm8opv6ZrBWA4alhM+iPYEcta5qD6H9/Bm8YIs
	 EjZ12YIlP0hukvkKEafULwWzBAOAIS7+xsclaudXv34TxzTfk266agtNR6KE/8nkOYIBp
	 LE81H6IVBzZjyxS74Ncp9Dx/XvgO1U+Q5EbqE9ZEFDuhyPA2r63T88oYfDYMRipktMg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796814225;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:X-Mimecast-MFC-AGG-ID:
	 Received:Received:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:
	 References:MIME-Version:X-Scanned-By:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Transfer-Encoding:content-type:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=WvOt7a2a2vGLz+DL5F5Gxm7SQ7PBuWarVAnzeqe/PH4=;
	b=s6HhkVINgi+ez6lYQCAu+NyMLzh9IgdS8bFKQxymcW0oCBjcoQMDgBhMaIopSBvmyRha
	 iUr6JHs4x/lv1nU4EpE4liRMSDmr2jHyLVjcj+RyWyZWV43q/bv2ZJy1hgeAWLMZh38AN
	 48ir8N165fVrORnzQvx6IHucJjPp5axfBgz3hRwi7idqVBOQoVLo8229CWrHtPx7ffJMI
	 qm8TdgjVvsGyA9zOIehCoUvPzqNVMKj9/mATOpuDLjyH6GlSRz1IxzRYHmR3LjsvC1e0q
	 Un8Z6JGfehTcmrAQDmU6jmwp0EL5j/a44n/KcaCOgAV+EWZYrA7SRs+VpgpM6ZXUrcg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796814225;
	bh=WvOt7a2a2vGLz+DL5F5Gxm7SQ7PBuWarVAnzeqe/PH4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=dmmRCju+IJzS6Lsz72jc7IobBclgdnL7rgVJGo5MWX3gd1dmW6E1Dkt9x8UznkcIz
	 cZYDUqGUg25cBb6PNa1jXamNjPYU0kVvcsGCxoURF3A+4xEXS81bfQn9HxjxKueCX0
	 +oVgepZNTQAppAel6d8iZLqwYx9akCJvhwkyDqOexYepem0He0vh1kAFE8ow2+yWMG
	 crCsu8kH7I3h8j3GM9JAa4bylKJJJO+XzIWT0a775cRLNtYcYdk+ocamfL+9AuWBmt
	 lk7MUf9zBlabCzKzWmvVEBNQIg4r48MtUn3KG5lTkQ086zhOmreP4331+UmEFmuhwe
	 i8OwuWQMsZvKQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 59C0380A47;
	Wed,  9 Dec 2026 11:03:45 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id CF5169E2
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 11:03:43 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id B436F40543
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 11:03:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vYlLi1kNdL62 for <intel-wired-lan@lists.osuosl.org>;
 Wed,  9 Dec 2026 11:03:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org D2C5540478
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=170.10.129.124
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=170.10.129.124;
 helo=us-smtp-delivery-124.mimecast.com; envelope-from=poros@redhat.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=redhat.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com
 header.a=rsa-sha256 header.s=mimecast20190719 header.b=dHeyA7Rz
Received: from us-smtp-delivery-124.mimecast.com
 (us-smtp-delivery-124.mimecast.com [170.10.129.124])
 by smtp4.osuosl.org (Postfix) with ESMTPS id D2C5540478
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 11:03:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796814222;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=WvOt7a2a2vGLz+DL5F5Gxm7SQ7PBuWarVAnzeqe/PH4=;
 b=dHeyA7Rz2ne/zjsMF10UkMSqeQ+geNkAQe6gML0FNd23mrk7eBgbCnzed9dQJUOKaEiDGB
 3D/Ikz3+gEEk+hk3Ql2gG6ldjQv3BRMToMY+YD6p30XVL1p8wJlLkt2H4idDB5XmfjfgGI
 jiOSrHc8BDuzujVAW5Twtu0pJWMELO0=
X-MC-Rep: binary re single
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-669-1T78PAyePw2gQudgLDItIA-1; Wed,
 9 Dec 2026 11:03:36 +0000
X-MC-Unique: 1T78PAyePw2gQudgLDItIA-1
X-Mimecast-MFC-AGG-ID: 1T78PAyePw2gQudgLDItIA_1796814214
Received: from mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.12])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id B5BBA18009EB; Wed,  9 Dec 2026 11:03:33 +0000 (UTC)
Received: from poros-thinkpadp16vgen1.redhat.corp
 (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
 by mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id F1F4719560AB; Wed,  9 Dec 2026 11:03:27 +0000 (UTC)
From: Petr Oros <poros@redhat.com>
To: przemyslaw.kitszel@intel.com
Cc: netdev@vger.kernel.org, anthony.l.nguyen@intel.com, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, aleksander.lobakin@intel.com, ast@kernel.org,
 daniel@iogearbox.net, hawk@kernel.org, john.fastabend@gmail.com,
 sdf@fomichev.me, michal.swiatkowski@linux.intel.com, jbrandeb@kernel.org,
 stephen@networkplumber.org, intel-wired-lan@lists.osuosl.org,
 linux-kernel@vger.kernel.org, bpf@vger.kernel.org
Subject: Re: [PATCH net v2 00/10] ice: port missing i40e fixes
Date: Wed,  9 Dec 2026 12:02:44 +0100
Message-ID: <20261209110246.1130521-6-poros@redhat.com>
In-Reply-To: <fd5a7211-7fe1-4556-b15c-ac310e476a5c@intel.com>
References: <20261207102028.1027184-1-poros@redhat.com>
 <fd5a7211-7fe1-4556-b15c-ac310e476a5c@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.12
X-Mimecast-MFC-PROC-ID: Hxrxi6fkzjbZ1SRXj1mYyCDvmuRB-Nz4Kzk-bt8Y6Jw_1796814214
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

On Tue, 08 Dec 2026 15:58:06 +0100, Przemek Kitszel wrote:
> thank you very much!
> let us know if sashiko reports are strong enough to pursue next revision
> or not

One of them is. Patch 1 has to take rtnl_lock around
udp_tunnel_nic_reset_ntf(). utn->lock does not cover the lifetime of
utn, and kernels before v6.17 still have the ASSERT_RTNL() in that
function. I will send v3 with that, the Safe Mode check in the same
place and the label rename in patch 3.

The other reports of Medium severity and up describe problems that are
there without the series. I replied to each of them and will send the
fixes separately.

