Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EFAE606A329
	for <intel-wired-lan@archiver.kernel.org>; Thu, 17 Dec 2026 10:24:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=6In+ZKdc;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LCpHKkhn
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 31CC860AE3;
	Thu, 17 Dec 2026 10:24:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Lrdrgjdq9Yoh; Thu, 17 Dec 2026 10:24:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 4941160B36
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797503061;
	b=oJk9KzrbbERwLMvghOlBu6XDxleW+UxTtbyK0xCymj7h4kdpytiweWfGDKrQgFMM29Vj
	 E6uQwgUkTVQ/B/VUAAoFfZBZXJuh5psimnJvniR7JnGQZGboUSPr9Zy26H7PGLUEa3dHL
	 42yYr1vhPMwxr+A+bXQZySVqHiomUbTjRhyfhMqq2RAY2V7MsedDj7SQgmgc0u8I+CMds
	 g4F3OjXfQd0rSl18Si97TN64rrNtXuBDsR5vUpBMSzqeyA/vvcSC1GvjL6Qka3D/ijLEa
	 FyZx4smlomibZ8zw/lnXEsngVqQUo6XThkEL6lwEZQZosEIojxfl4fx3WeicsLMMLKg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797503061;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Message-ID:From:Subject:To:Cc:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:MIME-Version:Date:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=p06Bczfcf13TsMqF/X5OiSOTzJvlwynmZRjqCGAutLg=;
	b=LTNB+xrgjbBtCSxUWGxdE46lZMQ36Yc+OL5a457RVThoHnwHCQkYwMqlxOQwaKQkbqe8
	 LcEJMRr19XLRZuZsU45YWqrBu9WqcSVSuDVy5UKXZwSpexXu8ABX1YPDugbQxFRJOgki8
	 Yklj0YsTROuHE2dy/QFDSekKSWIVhtEjefoF7RnitQ1HvTMPP5jL+s04L6C8+fV/NSSuA
	 Etm6iGvKhGtIFo9uDWfLEzEiuv5kPlMga3q/IwPuAHapl0AzCxzw68BnAMm4U09+LVazN
	 huYKfpuGG59nxBSFEC5T7EFood32OKAtXHA9XhHDBXyTjwmJzR/M3lxYv/e9GEJ9IrQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LCpHKkhn;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797503061;
	bh=p06Bczfcf13TsMqF/X5OiSOTzJvlwynmZRjqCGAutLg=;
	h=From:Subject:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=6In+ZKdca1Oc5WuPVeVKBUFU96xgQPAObf9YZ/g26ZGCMs3MVwUUi5BzkT9I4pXSC
	 2hf5+cKW25jQtL2k22JB9nNiv0GQxZFVmW22/R29nPckZYrg83+oP0VhT+cH5Nt93R
	 568zIACObyfu4x4g5x/yQ+XRlXp3nkSWE28zP5yFSGzeCJp4XWdx5/XDVJHxEAUrLn
	 yhInBprV+eYCRx9U9AXWOuA2WS6tKm4sawdsffnNzHai4FsatTw35hi+vOqLKyiJeI
	 pPAcw/AzV0z26NJU716tzBW1BOMszQu8gvpeshBhis6NFSvJf0z+vZhOcdQsMDdTby
	 MpLrU1Qmw0G8w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 4941160B36;
	Thu, 17 Dec 2026 10:24:21 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id DA174105
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 10:24:20 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id BCCD960AE3
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 10:24:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id nJDJ5Z6R3BMG for <intel-wired-lan@lists.osuosl.org>;
 Thu, 17 Dec 2026 10:24:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org F072E60B36
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=172.234.252.31
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.234.252.31;
 helo=sea.source.kernel.org; envelope-from=sashiko-bot@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=LCpHKkhn
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by smtp3.osuosl.org (Postfix) with ESMTPS id F072E60B36
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 10:24:16 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id ED85B441A9;
 Thu, 17 Dec 2026 10:24:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B3D7F1F01564;
 Thu, 17 Dec 2026 10:24:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797503055;
 bh=p06Bczfcf13TsMqF/X5OiSOTzJvlwynmZRjqCGAutLg=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=LCpHKkhnuXFIznQhEhBCBVw5lPk/3KGvcraUF9FAeq6s+ESNDK7JkzgdPIDjWA25B
 hTEL9OdQJrgVoPWNX5eCG2ALyH7KzBomqy6WgY7G0uLDMTTNZ85Jk12OifEhDJ6RPT
 9FUcFT+5BrXTtt0aAtpJw6P5r1z8ONQH99jhkla+rs2nj3iSjc3Jckfl7ge2tuN8x+
 4JOgHODggZ5dG5v6iILZ+T7t3daNJQSY2CkBzIFBbS607BnHIEaHi5yx/M6HyenN95
 5MUsOy6MbmOmxBGRnGpvLoq7Fgh/iTMW4ewH2+4yvExWv1B0j6buUqlmsaXT9iMreo
 OYy5hEIKasvkg==
Message-ID: <sashiko-outbox-275042@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v9 4/6] igb: fix RTNL assertions when resuming from
 runtime suspend
To: "Antonio Quartulli" <antonio@mandelbit.com>,
 intel-wired-lan@lists.osuosl.org
Cc: bpf@vger.kernel.org
In-Reply-To: <20261216102346.2580138-5-antonio@mandelbit.com>
References: <20261216102346.2580138-1-antonio@mandelbit.com>
 <20261216102346.2580138-5-antonio@mandelbit.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 10:24:15 +0000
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] igb: igb_rtnl_resume_task() links queue NAPIs while
  __IGB_DOWN is set
--

commit 20823608821739e830e4c8fbbafd700cf235ce70
Author: Antonio Quartulli <antonio@mandelbit.com>

igb: fix RTNL assertions when resuming from runtime suspend

This commit avoids RTNL assertions on runtime resume by deferring
netif_set_real_num_queues() and queue-to-NAPI linking to a new work item
(igb_rtnl_resume_task()), dropping packets for out-of-range queues in the
meantime, and moving the RSS key RTNL assertion into igb_set_rxfh().

> diff --git a/drivers/net/ethernet/intel/igb/igb_main.c b/drivers/net/ethe=
rnet/intel/igb/igb_main.c
> index d11bb83ff70ab..7b93c0d53c381 100644
> --- a/drivers/net/ethernet/intel/igb/igb_main.c
> +++ b/drivers/net/ethernet/intel/igb/igb_main.c

[ ... ]

> @@ -4169,10 +4172,45 @@ static int igb_sw_init(struct igb_adapter *adapte=
r)
>  	return 0;
>  }
> =20
> +static void igb_link_queue_napis(struct igb_adapter *adapter)
> +{
> +	int i;
> +
> +	for (i =3D 0; i < adapter->num_q_vectors; i++)
> +		igb_set_queue_napi(adapter, i, &adapter->q_vector[i]->napi);
> +}
> +
> +/* Some settings need RTNL, which isn't held when resuming from runtime
> + * suspend: apply them from here instead, if the device is still up. Once
> + * it's resumed, no resume or suspend can run until pm_runtime_put(). Th=
ere
> + * are no q_vectors after a failed resume, or a system suspend or shutdo=
wn
> + * that started after the runtime resume.
> + */
> +static void igb_rtnl_resume_task(struct work_struct *work)
> +{
> +	struct igb_adapter *adapter =3D container_of(work, struct igb_adapter,
> +						   rtnl_resume_task);
> +	struct device *dev =3D &adapter->pdev->dev;
> +
> +	rtnl_lock();
> +	if (pm_runtime_get_sync(dev) >=3D 0 && netif_running(adapter->netdev) &&
> +	    adapter->num_q_vectors) {
> +		if (netif_set_real_num_queues(adapter->netdev,
> +					      adapter->num_tx_queues,
> +					      adapter->num_rx_queues))
> +			netdev_err(adapter->netdev,
> +				   "error setting real queue count\n");
> +		igb_link_queue_napis(adapter);
> +	}
> +	pm_runtime_put(dev);
> +	rtnl_unlock();
> +}

[Severity: Medium]
Can igb_link_queue_napis() leave dangling rxq->napi and txq->napi pointers
when __IGB_DOWN is set?

If PCI error recovery runs before igb_rtnl_resume_task() takes
rtnl_lock(), igb_down() sets __IGB_DOWN and unlinks the queue NAPIs while
netif_running() and adapter->num_q_vectors stay non-zero, so
igb_rtnl_resume_task() re-links the queues to disabled NAPIs.

CPU0                                CPU1
----                                ----
__igb_resume(..., true)
  schedule_work(&rtnl_resume_task)
                                    igb_io_error_detected()
                                      netif_device_detach()
                                      igb_down()
                                        set __IGB_DOWN
                                        igb_set_queue_napi(..., NULL)
igb_rtnl_resume_task()
  rtnl_lock()
  igb_link_queue_napis()
  rtnl_unlock()
                                    igb_close()
                                      !netif_device_present -> returns 0
                                    __igb_shutdown()
                                      igb_clear_interrupt_scheme()
                                        kfree_rcu(q_vector, rcu)
                                    netdev_nl_queue_fill_one()
                                      nla_put_napi_id(rxq->napi)
                                        <-- use-after-free

Once the detached interface is closed, igb_close() skips __igb_close() and
leaves the queue NAPI pointers set, so a later __igb_shutdown() frees the
q_vectors without clearing them.  After the RCU grace period,
NETDEV_CMD_QUEUE_GET hits a use-after-free read in nla_put_napi_id().

Guarding igb_link_queue_napis(adapter) with !test_bit(__IGB_DOWN,
&adapter->state) keeps the queue-count update across PCI error recovery
while preventing dangling NAPI links, since igb_up() re-links them when
the device comes back up.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216102346.2580=
138-1-antonio@mandelbit.com?part=3D4
