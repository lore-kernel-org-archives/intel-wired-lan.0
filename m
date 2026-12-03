Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 684EC606A322
	for <intel-wired-lan@archiver.kernel.org>; Thu,  3 Dec 2026 10:56:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=TyUk7rpE;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=PLxu0Fl+
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 43AEC40983;
	Thu,  3 Dec 2026 10:56:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id zzbIbS2ymMIg; Thu,  3 Dec 2026 10:56:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 821BC40984
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796295363;
	b=N6iLJkE9AY7riikoQYm1MYJJBpztebV98aTWKR0n3iTqaifAce3nG6NqxqtPpKwsvGjX
	 Wz1vJe+GrUjaLQ4xa8/JavzUd6aYrMti66ejgrEMB53Mf1OugZdQ3M6XmmZgR/EB+MRBF
	 E3OIhZtc+EyF5r8qX1YYiZTEaBu6T529SywlUg3h/rPe1RfqBJPt80QG9YFo9Vk4IVrfz
	 5iYFc9M7TxMoFZ67FZ1q67RNkqa4agZWJUqfrH01NJ6OS27c/wTyMvEZeTuoJh+ubfo6V
	 qg92SUaksOz40pnjKz32YTg8l89WcEYymYlpL0K/ryeU8C5npGpXg8uggfCLIUBz0XQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796295363;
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
	bh=Cs8rOSmcjuowtvgjvyxxmOPSQaQfzo4yYcjDC7xqAT0=;
	b=OPlvj9ilxoUlCApJzsIptQAGMuuSJ6QANDq7TQHryJpsjqZgwQxzR2wDCDDwklq00ZNY
	 W8vok0QJSi5Za1xap/hQNez3K7iMSCKwW0RNw6xKhEbB8dm/Yw706SrNZ3aBs5cxFgfQ4
	 +LztDyMjmwzhmvTnLGneqkOnKdN/bKvKYarxqBkHaKUrxjvbFEQxfe3JJWKt/ojNE4gjH
	 kWXvRvgA3y4P5dx3C3DaPZsX0V2+d/VO1UoVe4mhrcbntcu0StkSof/xwJZaucL9z5T46
	 +lb4UzSXjRErSGk3UJJBlOy9ZhqOs0LyFxQog9rLJHj5fQWYeIzQpm8zqK2ZebyGJyg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796295363;
	bh=Cs8rOSmcjuowtvgjvyxxmOPSQaQfzo4yYcjDC7xqAT0=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=TyUk7rpEIO+RTtMbo8TjgO5lMeQGu9EDYl+d0io/34CTb0BbJQtpWW5ct3ud6LMNS
	 9BMQSKJYG1LOoP6Wds6wr8tZt9blqHww/TLeEKM/VL/ZxDL7hkHs2ZywWQwew/9wja
	 PmVC07keCndYLy/LeL1h/w5dtqxc8Q0R31a0i+sXgDeYofXandouYnWstKsPq1RKIk
	 oPnmlOsVgM+OEbNolGboJ3kDS+lM17Z/+Z73Y7kn55Nnro2JAXJyuvyWrWVhGgomiK
	 N3QgJiXDTMFUyZa3K8mc2j8se2XVlWOM8A4iuNs9eQUFUWO8dwZUYyTsdohwsFuMGI
	 w+WMzj8RFbcEA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 821BC40984;
	Thu,  3 Dec 2026 10:56:03 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 42C1096F
 for <intel-wired-lan@lists.osuosl.org>; Thu,  3 Dec 2026 10:56:02 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 34DEA400C7
 for <intel-wired-lan@lists.osuosl.org>; Thu,  3 Dec 2026 10:56:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id cmcUtuNe5VXS for <intel-wired-lan@lists.osuosl.org>;
 Thu,  3 Dec 2026 10:56:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 57D584008C
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=170.10.129.124
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=170.10.129.124;
 helo=us-smtp-delivery-124.mimecast.com; envelope-from=ivecera@redhat.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=redhat.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256
 header.s=mimecast20190719 header.b=PLxu0Fl+
Received: from us-smtp-delivery-124.mimecast.com
 (us-smtp-delivery-124.mimecast.com [170.10.129.124])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 57D584008C
 for <intel-wired-lan@lists.osuosl.org>; Thu,  3 Dec 2026 10:55:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796295357;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=Cs8rOSmcjuowtvgjvyxxmOPSQaQfzo4yYcjDC7xqAT0=;
 b=PLxu0Fl+1ab+8Jefd1xQQmwA9svlj458dvkNq7B6gxp81LUGgcjt2W5Y8+IXLs1CWdyERd
 a/hotxMegtUOQgUtyd/tTT9gmFGAE6fWDMIs92HcK05tMsHpgjTL+x2bwg3XpQmCfLJ/74
 6q7D+hJm0ZIaPuI6oJkr045l415mHmU=
X-MC-Rep: binary re single
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-681-cQJzns2TO4ihNEk5oyVLYw-1; Thu,
 3 Dec 2026 10:55:52 +0000
X-MC-Unique: cQJzns2TO4ihNEk5oyVLYw-1
X-Mimecast-MFC-AGG-ID: cQJzns2TO4ihNEk5oyVLYw_1796295349
Received: from mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.95])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 65C6219774F4; Thu,  3 Dec 2026 10:55:49 +0000 (UTC)
Received: from [100.91.101.41] (headnet04.pony-001.prod.iad2.dc.redhat.com
 [10.2.32.116])
 by mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id C7D95B8D; Thu,  3 Dec 2026 10:55:41 +0000 (UTC)
Message-ID: <cdc7fdcc-8a68-4170-92d0-94d687b7932a@redhat.com>
Date: Thu, 3 Dec 2026 11:55:40 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net v7 1/4] ice: stop the service task before the PF is
 unloaded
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
 <20261202071642.2527605-2-poros@redhat.com>
From: Ivan Vecera <ivecera@redhat.com>
In-Reply-To: <20261202071642.2527605-2-poros@redhat.com>
X-Scanned-By: MIMEDefang 3.6 on 10.30.177.95
X-Mimecast-MFC-PROC-ID: UQPjKDDOXw48FMkm_QwEqU7F4KZt3hnqLjVXEweZjBk_1796295349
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
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/2/26 08:16, Petr Oros wrote:
> Commit 8a37f9e2ff40 ("ice: move ice_deinit_dev() to the end of deinit
> paths") moved the service task stop and the cancel of the AdminQ event
> waiters from after ice_free_vfs() to the end of ice_remove(). Since then
> a queued or running service task can still walk pf->vsi[] while
> ice_remove_arfs(), ice_unload() and ice_deinit() free the aRFS filters,
> the netdev, the LAG and the VSIs. A last run that takes longer than a
> timer period also arms the service timer again after the stop at the
> end has deleted it, and the timer then fires after the PF is freed.
> 
> Stop the service task and cancel the waiters after ice_free_vfs() again,
> and make that stop final. The new ice_service_task_shutdown() also
> disables the work and shuts the timer down, so a caller that passed the
> ICE_SERVICE_DIS test before the stop can no longer queue the work, and
> a run in progress can no longer arm the timer after its delete. The
> recovery mode branch of ice_remove() gets the same final stop. The stop
> in ice_deinit_dev() stays for its other callers. As
> before that commit, a devlink flash that is still running when the
> driver is removed fails, at the latest when its next AdminQ wait times
> out.
> 
> This only hardens the removal path. ice_devlink_reinit_down() and the
> error paths of ice_probe() and ice_devlink_reinit_up() also tear the PF
> down before they stop the service task, all three are older than that
> commit and are not changed here.
> 
> Found by AI code review. Validated on an E810-C (FW 8.1.1, ICE COMMS
> package 1.3.55.0) with a test-only 12 s delay in ice_sync_fltr_subtask()
> after it took the VSI pointer, armed right before a promisc change and
> rmmod ice. Without this patch KASAN reports a slab-use-after-free in
> ice_vsi_fltr_changed() on the freed main VSI, and the kernel then faults
> in call_timer_fn() on the timer function of the unloaded module. With it
> rmmod waits for the run and nothing is reported. Also tested by removing
> the driver during switchdev sessions and with four VFs bound to iavf. No
> kernel selftests cover this.
> 
> Fixes: 8a37f9e2ff40 ("ice: move ice_deinit_dev() to the end of deinit paths")
> Signed-off-by: Petr Oros <poros@redhat.com>
Reviewed-by: Ivan Vecera <ivecera@redhat.com>

